// =============================================
// File: languages\buchar\ast\src\buchar_symbolic.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/ast/buchar_symbolic.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::buchar::ast {

SymDiffASTNode::SymDiffASTNode(const std::string& var_name, const std::string& order, std::unique_ptr<::bucle::ast::BaseASTNode> EXPR)
    : var_name(var_name), order(order), EXPR(std::move(EXPR)) {}

void SymDiffASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "var_name",
        [](void* obj, const std::string& txt) {
            static_cast<SymDiffASTNode*>(obj)->var_name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<SymDiffASTNode*>(obj)->var_name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<SymDiffASTNode*>(obj)->var_name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<SymDiffASTNode*>(obj)->var_name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "order",
        [](void* obj, const std::string& txt) {
            static_cast<SymDiffASTNode*>(obj)->order = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<SymDiffASTNode*>(obj)->order;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<SymDiffASTNode*>(obj)->order = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<SymDiffASTNode*>(obj)->order;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymDiffASTNode*>(obj)->EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymDiffASTNode*>(obj)->EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SymSimplifyASTNode::SymSimplifyASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR)
    : EXPR(std::move(EXPR)) {}

void SymSimplifyASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymSimplifyASTNode*>(obj)->EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymSimplifyASTNode*>(obj)->EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SymExpandASTNode::SymExpandASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR)
    : EXPR(std::move(EXPR)) {}

void SymExpandASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymExpandASTNode*>(obj)->EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymExpandASTNode*>(obj)->EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SymFactorASTNode::SymFactorASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR)
    : EXPR(std::move(EXPR)) {}

void SymFactorASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymFactorASTNode*>(obj)->EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymFactorASTNode*>(obj)->EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SymCanonicalASTNode::SymCanonicalASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR)
    : EXPR(std::move(EXPR)) {}

void SymCanonicalASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymCanonicalASTNode*>(obj)->EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymCanonicalASTNode*>(obj)->EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SymIntegrateASTNode::SymIntegrateASTNode(const std::string& var_name, const std::string& is_definite, std::unique_ptr<::bucle::ast::BaseASTNode> LOWER, std::unique_ptr<::bucle::ast::BaseASTNode> UPPER, std::unique_ptr<::bucle::ast::BaseASTNode> EXPR)
    : var_name(var_name), is_definite(is_definite), LOWER(std::move(LOWER)), UPPER(std::move(UPPER)), EXPR(std::move(EXPR)) {}

void SymIntegrateASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "var_name",
        [](void* obj, const std::string& txt) {
            static_cast<SymIntegrateASTNode*>(obj)->var_name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<SymIntegrateASTNode*>(obj)->var_name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<SymIntegrateASTNode*>(obj)->var_name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<SymIntegrateASTNode*>(obj)->var_name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "is_definite",
        [](void* obj, const std::string& txt) {
            static_cast<SymIntegrateASTNode*>(obj)->is_definite = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<SymIntegrateASTNode*>(obj)->is_definite;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<SymIntegrateASTNode*>(obj)->is_definite = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<SymIntegrateASTNode*>(obj)->is_definite;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "LOWER",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymIntegrateASTNode*>(obj)->LOWER;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymIntegrateASTNode*>(obj)->LOWER;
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
            auto& fieldPtr = static_cast<SymIntegrateASTNode*>(obj)->UPPER;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymIntegrateASTNode*>(obj)->UPPER;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymIntegrateASTNode*>(obj)->EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymIntegrateASTNode*>(obj)->EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SymSubstituteASTNode::SymSubstituteASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> BINDINGS, std::unique_ptr<::bucle::ast::BaseASTNode> EXPR)
    : BINDINGS(std::move(BINDINGS)), EXPR(std::move(EXPR)) {}

void SymSubstituteASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "BINDINGS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymSubstituteASTNode*>(obj)->BINDINGS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymSubstituteASTNode*>(obj)->BINDINGS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymSubstituteASTNode*>(obj)->EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymSubstituteASTNode*>(obj)->EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SymSeriesASTNode::SymSeriesASTNode(const std::string& var_name, const std::string& order, std::unique_ptr<::bucle::ast::BaseASTNode> POINT, std::unique_ptr<::bucle::ast::BaseASTNode> EXPR)
    : var_name(var_name), order(order), POINT(std::move(POINT)), EXPR(std::move(EXPR)) {}

void SymSeriesASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "var_name",
        [](void* obj, const std::string& txt) {
            static_cast<SymSeriesASTNode*>(obj)->var_name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<SymSeriesASTNode*>(obj)->var_name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<SymSeriesASTNode*>(obj)->var_name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<SymSeriesASTNode*>(obj)->var_name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "order",
        [](void* obj, const std::string& txt) {
            static_cast<SymSeriesASTNode*>(obj)->order = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<SymSeriesASTNode*>(obj)->order;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<SymSeriesASTNode*>(obj)->order = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<SymSeriesASTNode*>(obj)->order;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "POINT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymSeriesASTNode*>(obj)->POINT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymSeriesASTNode*>(obj)->POINT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymSeriesASTNode*>(obj)->EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymSeriesASTNode*>(obj)->EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SymTextASTNode::SymTextASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR)
    : EXPR(std::move(EXPR)) {}

void SymTextASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymTextASTNode*>(obj)->EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymTextASTNode*>(obj)->EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SymLatexASTNode::SymLatexASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR)
    : EXPR(std::move(EXPR)) {}

void SymLatexASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymLatexASTNode*>(obj)->EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymLatexASTNode*>(obj)->EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SymUnitsASTNode::SymUnitsASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR)
    : EXPR(std::move(EXPR)) {}

void SymUnitsASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymUnitsASTNode*>(obj)->EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymUnitsASTNode*>(obj)->EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SymDimensionASTNode::SymDimensionASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR)
    : EXPR(std::move(EXPR)) {}

void SymDimensionASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymDimensionASTNode*>(obj)->EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymDimensionASTNode*>(obj)->EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SymEvalASTNode::SymEvalASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> BINDINGS, std::unique_ptr<::bucle::ast::BaseASTNode> EXPR)
    : BINDINGS(std::move(BINDINGS)), EXPR(std::move(EXPR)) {}

void SymEvalASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "BINDINGS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymEvalASTNode*>(obj)->BINDINGS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymEvalASTNode*>(obj)->BINDINGS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymEvalASTNode*>(obj)->EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymEvalASTNode*>(obj)->EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SymBindingItemASTNode::SymBindingItemASTNode(const std::string& name, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT)
    : name(name), VALUE(std::move(VALUE)), NEXT(std::move(NEXT)) {}

void SymBindingItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "name",
        [](void* obj, const std::string& txt) {
            static_cast<SymBindingItemASTNode*>(obj)->name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<SymBindingItemASTNode*>(obj)->name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<SymBindingItemASTNode*>(obj)->name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<SymBindingItemASTNode*>(obj)->name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "VALUE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymBindingItemASTNode*>(obj)->VALUE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymBindingItemASTNode*>(obj)->VALUE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "NEXT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymBindingItemASTNode*>(obj)->NEXT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymBindingItemASTNode*>(obj)->NEXT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerSymbolicNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<SymDiffASTNode>("SymDiffASTNode");
    reg->add<SymSimplifyASTNode>("SymSimplifyASTNode");
    reg->add<SymExpandASTNode>("SymExpandASTNode");
    reg->add<SymFactorASTNode>("SymFactorASTNode");
    reg->add<SymCanonicalASTNode>("SymCanonicalASTNode");
    reg->add<SymIntegrateASTNode>("SymIntegrateASTNode");
    reg->add<SymSubstituteASTNode>("SymSubstituteASTNode");
    reg->add<SymSeriesASTNode>("SymSeriesASTNode");
    reg->add<SymTextASTNode>("SymTextASTNode");
    reg->add<SymLatexASTNode>("SymLatexASTNode");
    reg->add<SymUnitsASTNode>("SymUnitsASTNode");
    reg->add<SymDimensionASTNode>("SymDimensionASTNode");
    reg->add<SymEvalASTNode>("SymEvalASTNode");
    reg->add<SymBindingItemASTNode>("SymBindingItemASTNode");
}

} // namespace bucle::langs::buchar::ast
