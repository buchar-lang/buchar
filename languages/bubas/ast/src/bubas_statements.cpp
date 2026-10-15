// =============================================
// File: languages\bubas\ast\src\bubas_statements.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/ast/bubas_statements.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::bubas::ast {

ProgramBlockASTNode::ProgramBlockASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LINES)
    : LINES(std::move(LINES)) {}

void ProgramBlockASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "LINES",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ProgramBlockASTNode*>(obj)->LINES;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ProgramBlockASTNode*>(obj)->LINES;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

ProgramLineASTNode::ProgramLineASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LINE_NUMBER, std::unique_ptr<::bucle::ast::BaseASTNode> STATEMENTS)
    : LINE_NUMBER(std::move(LINE_NUMBER)), STATEMENTS(std::move(STATEMENTS)) {}

void ProgramLineASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "LINE_NUMBER",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ProgramLineASTNode*>(obj)->LINE_NUMBER;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ProgramLineASTNode*>(obj)->LINE_NUMBER;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "STATEMENTS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ProgramLineASTNode*>(obj)->STATEMENTS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ProgramLineASTNode*>(obj)->STATEMENTS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

AssignmentASTNode::AssignmentASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TARGET, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE)
    : TARGET(std::move(TARGET)), VALUE(std::move(VALUE)) {}

void AssignmentASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "TARGET",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<AssignmentASTNode*>(obj)->TARGET;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<AssignmentASTNode*>(obj)->TARGET;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "VALUE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<AssignmentASTNode*>(obj)->VALUE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<AssignmentASTNode*>(obj)->VALUE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

PrintStatementASTNode::PrintStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> SEQUENCE)
    : SEQUENCE(std::move(SEQUENCE)) {}

void PrintStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "SEQUENCE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<PrintStatementASTNode*>(obj)->SEQUENCE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<PrintStatementASTNode*>(obj)->SEQUENCE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

PrintExpressionItemASTNode::PrintExpressionItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPRESSION)
    : EXPRESSION(std::move(EXPRESSION)) {}

void PrintExpressionItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "EXPRESSION",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<PrintExpressionItemASTNode*>(obj)->EXPRESSION;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<PrintExpressionItemASTNode*>(obj)->EXPRESSION;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

PrintSeparatorItemASTNode::PrintSeparatorItemASTNode(const std::string& separator, const std::string& symbol)
    : separator(separator), symbol(symbol) {}

void PrintSeparatorItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "separator",
        [](void* obj, const std::string& txt) {
            static_cast<PrintSeparatorItemASTNode*>(obj)->separator = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<PrintSeparatorItemASTNode*>(obj)->separator;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<PrintSeparatorItemASTNode*>(obj)->separator = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<PrintSeparatorItemASTNode*>(obj)->separator;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "symbol",
        [](void* obj, const std::string& txt) {
            static_cast<PrintSeparatorItemASTNode*>(obj)->symbol = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<PrintSeparatorItemASTNode*>(obj)->symbol;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<PrintSeparatorItemASTNode*>(obj)->symbol = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<PrintSeparatorItemASTNode*>(obj)->symbol;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

InputStatementASTNode::InputStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TARGET)
    : TARGET(std::move(TARGET)) {}

void InputStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "TARGET",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<InputStatementASTNode*>(obj)->TARGET;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<InputStatementASTNode*>(obj)->TARGET;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

IfStatementASTNode::IfStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CONDITION, std::unique_ptr<::bucle::ast::BaseASTNode> THEN_BRANCH)
    : CONDITION(std::move(CONDITION)), THEN_BRANCH(std::move(THEN_BRANCH)) {}

void IfStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "CONDITION",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<IfStatementASTNode*>(obj)->CONDITION;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<IfStatementASTNode*>(obj)->CONDITION;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "THEN_BRANCH",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<IfStatementASTNode*>(obj)->THEN_BRANCH;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<IfStatementASTNode*>(obj)->THEN_BRANCH;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

ForStatementASTNode::ForStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VARIABLE, std::unique_ptr<::bucle::ast::BaseASTNode> FROM, std::unique_ptr<::bucle::ast::BaseASTNode> TO, std::unique_ptr<::bucle::ast::BaseASTNode> STEP)
    : VARIABLE(std::move(VARIABLE)), FROM(std::move(FROM)), TO(std::move(TO)), STEP(std::move(STEP)) {}

void ForStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "VARIABLE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->VARIABLE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->VARIABLE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "FROM",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->FROM;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->FROM;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "TO",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->TO;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->TO;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "STEP",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->STEP;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->STEP;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

NextStatementASTNode::NextStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VARIABLE)
    : VARIABLE(std::move(VARIABLE)) {}

void NextStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "VARIABLE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<NextStatementASTNode*>(obj)->VARIABLE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<NextStatementASTNode*>(obj)->VARIABLE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

GotoStatementASTNode::GotoStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TARGET)
    : TARGET(std::move(TARGET)) {}

void GotoStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "TARGET",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<GotoStatementASTNode*>(obj)->TARGET;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<GotoStatementASTNode*>(obj)->TARGET;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

GosubStatementASTNode::GosubStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TARGET)
    : TARGET(std::move(TARGET)) {}

void GosubStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "TARGET",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<GosubStatementASTNode*>(obj)->TARGET;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<GosubStatementASTNode*>(obj)->TARGET;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void ReturnStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
}

FunctionDeclarationASTNode::FunctionDeclarationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS, std::unique_ptr<::bucle::ast::BaseASTNode> BODY)
    : NAME(std::move(NAME)), PARAMETERS(std::move(PARAMETERS)), BODY(std::move(BODY)) {}

void FunctionDeclarationASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "NAME",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FunctionDeclarationASTNode*>(obj)->NAME;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FunctionDeclarationASTNode*>(obj)->NAME;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "PARAMETERS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FunctionDeclarationASTNode*>(obj)->PARAMETERS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FunctionDeclarationASTNode*>(obj)->PARAMETERS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "BODY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FunctionDeclarationASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FunctionDeclarationASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

DimStatementASTNode::DimStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT, std::unique_ptr<::bucle::ast::BaseASTNode> DIMENSIONS)
    : IDENT(std::move(IDENT)), DIMENSIONS(std::move(DIMENSIONS)) {}

void DimStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "IDENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<DimStatementASTNode*>(obj)->IDENT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<DimStatementASTNode*>(obj)->IDENT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "DIMENSIONS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<DimStatementASTNode*>(obj)->DIMENSIONS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<DimStatementASTNode*>(obj)->DIMENSIONS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void StopStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
}

void registerStatementsNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<ProgramBlockASTNode>("ProgramBlockASTNode");
    reg->add<ProgramLineASTNode>("ProgramLineASTNode");
    reg->add<AssignmentASTNode>("AssignmentASTNode");
    reg->add<PrintStatementASTNode>("PrintStatementASTNode");
    reg->add<PrintExpressionItemASTNode>("PrintExpressionItemASTNode");
    reg->add<PrintSeparatorItemASTNode>("PrintSeparatorItemASTNode");
    reg->add<InputStatementASTNode>("InputStatementASTNode");
    reg->add<IfStatementASTNode>("IfStatementASTNode");
    reg->add<ForStatementASTNode>("ForStatementASTNode");
    reg->add<NextStatementASTNode>("NextStatementASTNode");
    reg->add<GotoStatementASTNode>("GotoStatementASTNode");
    reg->add<GosubStatementASTNode>("GosubStatementASTNode");
    reg->add<ReturnStatementASTNode>("ReturnStatementASTNode");
    reg->add<FunctionDeclarationASTNode>("FunctionDeclarationASTNode");
    reg->add<DimStatementASTNode>("DimStatementASTNode");
    reg->add<StopStatementASTNode>("StopStatementASTNode");
}

} // namespace bucle::langs::bubas::ast
