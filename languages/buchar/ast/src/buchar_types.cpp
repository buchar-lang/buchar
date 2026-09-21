// =============================================
// File: languages\buchar\ast\src\buchar_types.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/ast/buchar_types.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::buchar::ast {

PrimitiveTypeASTNode::PrimitiveTypeASTNode(const std::string& name)
    : name(name) {}

void PrimitiveTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "name",
        [](void* obj, const std::string& txt) {
            static_cast<PrimitiveTypeASTNode*>(obj)->name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<PrimitiveTypeASTNode*>(obj)->name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<PrimitiveTypeASTNode*>(obj)->name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<PrimitiveTypeASTNode*>(obj)->name;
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

QuantityTypeASTNode::QuantityTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> DIM_EXPR)
    : DIM_EXPR(std::move(DIM_EXPR)) {}

void QuantityTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "DIM_EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<QuantityTypeASTNode*>(obj)->DIM_EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<QuantityTypeASTNode*>(obj)->DIM_EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

QuantityArrayTypeASTNode::QuantityArrayTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> DIM_EXPR, std::unique_ptr<::bucle::ast::BaseASTNode> SIZE_NODE)
    : DIM_EXPR(std::move(DIM_EXPR)), SIZE_NODE(std::move(SIZE_NODE)) {}

void QuantityArrayTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "DIM_EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<QuantityArrayTypeASTNode*>(obj)->DIM_EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<QuantityArrayTypeASTNode*>(obj)->DIM_EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "SIZE_NODE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<QuantityArrayTypeASTNode*>(obj)->SIZE_NODE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<QuantityArrayTypeASTNode*>(obj)->SIZE_NODE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

TupleTypeASTNode::TupleTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENTS)
    : ELEMENTS(std::move(ELEMENTS)) {}

void TupleTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ELEMENTS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<TupleTypeASTNode*>(obj)->ELEMENTS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<TupleTypeASTNode*>(obj)->ELEMENTS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

ArrayTypeASTNode::ArrayTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE)
    : ELEMENT_TYPE(std::move(ELEMENT_TYPE)) {}

void ArrayTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ELEMENT_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ArrayTypeASTNode*>(obj)->ELEMENT_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ArrayTypeASTNode*>(obj)->ELEMENT_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

DynArrayTypeASTNode::DynArrayTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> DIMS, const std::string& spelling)
    : ELEMENT_TYPE(std::move(ELEMENT_TYPE)), DIMS(std::move(DIMS)), spelling(spelling) {}

void DynArrayTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ELEMENT_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<DynArrayTypeASTNode*>(obj)->ELEMENT_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<DynArrayTypeASTNode*>(obj)->ELEMENT_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "DIMS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<DynArrayTypeASTNode*>(obj)->DIMS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<DynArrayTypeASTNode*>(obj)->DIMS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "spelling",
        [](void* obj, const std::string& txt) {
            static_cast<DynArrayTypeASTNode*>(obj)->spelling = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<DynArrayTypeASTNode*>(obj)->spelling;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<DynArrayTypeASTNode*>(obj)->spelling = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<DynArrayTypeASTNode*>(obj)->spelling;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

SparseArrayTypeASTNode::SparseArrayTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> DIMS)
    : ELEMENT_TYPE(std::move(ELEMENT_TYPE)), DIMS(std::move(DIMS)) {}

void SparseArrayTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ELEMENT_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SparseArrayTypeASTNode*>(obj)->ELEMENT_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SparseArrayTypeASTNode*>(obj)->ELEMENT_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "DIMS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SparseArrayTypeASTNode*>(obj)->DIMS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SparseArrayTypeASTNode*>(obj)->DIMS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SparseMatrixTypeASTNode::SparseMatrixTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> DIMS)
    : ELEMENT_TYPE(std::move(ELEMENT_TYPE)), DIMS(std::move(DIMS)) {}

void SparseMatrixTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ELEMENT_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SparseMatrixTypeASTNode*>(obj)->ELEMENT_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SparseMatrixTypeASTNode*>(obj)->ELEMENT_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "DIMS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SparseMatrixTypeASTNode*>(obj)->DIMS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SparseMatrixTypeASTNode*>(obj)->DIMS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

StaticArrayTypeASTNode::StaticArrayTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> DIMS)
    : ELEMENT_TYPE(std::move(ELEMENT_TYPE)), DIMS(std::move(DIMS)) {}

void StaticArrayTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ELEMENT_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<StaticArrayTypeASTNode*>(obj)->ELEMENT_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<StaticArrayTypeASTNode*>(obj)->ELEMENT_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "DIMS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<StaticArrayTypeASTNode*>(obj)->DIMS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<StaticArrayTypeASTNode*>(obj)->DIMS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

ViewTypeASTNode::ViewTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> DIMS)
    : ELEMENT_TYPE(std::move(ELEMENT_TYPE)), DIMS(std::move(DIMS)) {}

void ViewTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ELEMENT_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ViewTypeASTNode*>(obj)->ELEMENT_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ViewTypeASTNode*>(obj)->ELEMENT_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "DIMS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ViewTypeASTNode*>(obj)->DIMS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ViewTypeASTNode*>(obj)->DIMS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SliceSpecASTNode::SliceSpecASTNode(const std::string& is_range, std::unique_ptr<::bucle::ast::BaseASTNode> LOWER, std::unique_ptr<::bucle::ast::BaseASTNode> UPPER)
    : is_range(is_range), LOWER(std::move(LOWER)), UPPER(std::move(UPPER)) {}

void SliceSpecASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "is_range",
        [](void* obj, const std::string& txt) {
            static_cast<SliceSpecASTNode*>(obj)->is_range = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<SliceSpecASTNode*>(obj)->is_range;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<SliceSpecASTNode*>(obj)->is_range = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<SliceSpecASTNode*>(obj)->is_range;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "LOWER",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SliceSpecASTNode*>(obj)->LOWER;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SliceSpecASTNode*>(obj)->LOWER;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "UPPER",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SliceSpecASTNode*>(obj)->UPPER;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SliceSpecASTNode*>(obj)->UPPER;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

ViewConstructorASTNode::ViewConstructorASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> SPECS, std::unique_ptr<::bucle::ast::BaseASTNode> ARGS)
    : ELEMENT_TYPE(std::move(ELEMENT_TYPE)), SPECS(std::move(SPECS)), ARGS(std::move(ARGS)) {}

void ViewConstructorASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ELEMENT_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ViewConstructorASTNode*>(obj)->ELEMENT_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ViewConstructorASTNode*>(obj)->ELEMENT_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "SPECS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ViewConstructorASTNode*>(obj)->SPECS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ViewConstructorASTNode*>(obj)->SPECS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "ARGS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ViewConstructorASTNode*>(obj)->ARGS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ViewConstructorASTNode*>(obj)->ARGS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

StringSliceASTNode::StringSliceASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> SPECS, std::unique_ptr<::bucle::ast::BaseASTNode> SOURCE)
    : SPECS(std::move(SPECS)), SOURCE(std::move(SOURCE)) {}

void StringSliceASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "SPECS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<StringSliceASTNode*>(obj)->SPECS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<StringSliceASTNode*>(obj)->SPECS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "SOURCE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<StringSliceASTNode*>(obj)->SOURCE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<StringSliceASTNode*>(obj)->SOURCE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

RefTypeASTNode::RefTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE)
    : ELEMENT_TYPE(std::move(ELEMENT_TYPE)) {}

void RefTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ELEMENT_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<RefTypeASTNode*>(obj)->ELEMENT_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<RefTypeASTNode*>(obj)->ELEMENT_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

ListTypeASTNode::ListTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE)
    : ELEMENT_TYPE(std::move(ELEMENT_TYPE)) {}

void ListTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ELEMENT_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ListTypeASTNode*>(obj)->ELEMENT_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ListTypeASTNode*>(obj)->ELEMENT_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SetTypeASTNode::SetTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE)
    : ELEMENT_TYPE(std::move(ELEMENT_TYPE)) {}

void SetTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ELEMENT_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SetTypeASTNode*>(obj)->ELEMENT_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SetTypeASTNode*>(obj)->ELEMENT_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

AssocTypeASTNode::AssocTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> KEY_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE_TYPE)
    : KEY_TYPE(std::move(KEY_TYPE)), VALUE_TYPE(std::move(VALUE_TYPE)) {}

void AssocTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "KEY_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<AssocTypeASTNode*>(obj)->KEY_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<AssocTypeASTNode*>(obj)->KEY_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "VALUE_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<AssocTypeASTNode*>(obj)->VALUE_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<AssocTypeASTNode*>(obj)->VALUE_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

DefTypeSpecASTNode::DefTypeSpecASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> PARAMS, std::unique_ptr<::bucle::ast::BaseASTNode> RETURN_TYPE)
    : PARAMS(std::move(PARAMS)), RETURN_TYPE(std::move(RETURN_TYPE)) {}

void DefTypeSpecASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "PARAMS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<DefTypeSpecASTNode*>(obj)->PARAMS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<DefTypeSpecASTNode*>(obj)->PARAMS;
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
            auto& fieldPtr = static_cast<DefTypeSpecASTNode*>(obj)->RETURN_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<DefTypeSpecASTNode*>(obj)->RETURN_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerTypeNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<PrimitiveTypeASTNode>("PrimitiveTypeASTNode");
    reg->add<FixedStringTypeASTNode>("FixedStringTypeASTNode");
    reg->add<QuantityTypeASTNode>("QuantityTypeASTNode");
    reg->add<QuantityArrayTypeASTNode>("QuantityArrayTypeASTNode");
    reg->add<TupleTypeASTNode>("TupleTypeASTNode");
    reg->add<ArrayTypeASTNode>("ArrayTypeASTNode");
    reg->add<DynArrayTypeASTNode>("DynArrayTypeASTNode");
    reg->add<SparseArrayTypeASTNode>("SparseArrayTypeASTNode");
    reg->add<SparseMatrixTypeASTNode>("SparseMatrixTypeASTNode");
    reg->add<StaticArrayTypeASTNode>("StaticArrayTypeASTNode");
    reg->add<ViewTypeASTNode>("ViewTypeASTNode");
    reg->add<SliceSpecASTNode>("SliceSpecASTNode");
    reg->add<ViewConstructorASTNode>("ViewConstructorASTNode");
    reg->add<StringSliceASTNode>("StringSliceASTNode");
    reg->add<RefTypeASTNode>("RefTypeASTNode");
    reg->add<ListTypeASTNode>("ListTypeASTNode");
    reg->add<SetTypeASTNode>("SetTypeASTNode");
    reg->add<AssocTypeASTNode>("AssocTypeASTNode");
    reg->add<DefTypeSpecASTNode>("DefTypeSpecASTNode");
}

} // namespace bucle::langs::buchar::ast
