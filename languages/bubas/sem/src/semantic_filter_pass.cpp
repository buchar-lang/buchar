// =============================================
// File: languages\bubas\sem\src\semantic_filter_pass.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/sem/semantic_filter_pass.hpp>

#include <bucle/langs/bubas/sem/package.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/passes/registry.hpp>

#include <algorithm>
#include <cctype>
#include <cmath>
#include <cstddef>
#include <memory>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>

namespace bucle::langs::bubas::sem {
namespace {

using Node = ::bucle::ast::BaseASTNode;
using Action = Node::VisitCtl::Action;

enum class ValueType {
  Number,
  String,
  Void,
  Error
};

const char* type_name(ValueType type) {
  switch (type) {
    case ValueType::Number: return "number";
    case ValueType::String: return "string";
    case ValueType::Void:   return "void";
    case ValueType::Error:  return "error";
  }
  return "error";
}

std::string node_type_name(const Node& node) {
  std::string full;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), full);
  const auto pos = full.rfind("::");
  return pos == std::string::npos ? full : full.substr(pos + 2);
}

const Node* child(const Node& node, const char* field) {
  const Node* result = nullptr;
  (void)node.getField(field, result);
  return result;
}

std::string scalar(const Node& node, const char* field) {
  std::string result;
  (void)node.getFieldStr(field, result);
  return result;
}

std::vector<const Node*> sequence_items(const Node* head) {
  std::vector<const Node*> result;
  std::unordered_set<const Node*> seen;
  for (const Node* current = head;
       current && seen.insert(current).second;
       current = child(*current, "NEXT")) {
    if (const Node* item = child(*current, "ITEM")) result.push_back(item);
  }
  return result;
}

std::string canonical_name(std::string text) {
  std::transform(text.begin(), text.end(), text.begin(),
                 [](unsigned char ch) {
                   return static_cast<char>(std::tolower(ch));
                 });
  return text;
}

ValueType identifier_type(const Node& node) {
  const Node* typeNode = child(node, "TYPE");
  return typeNode && node_type_name(*typeNode) == "StringTypeASTNode"
      ? ValueType::String : ValueType::Number;
}

std::string identifier_text(const Node& node) {
  return scalar(node, "identifier");
}

std::string identifier_key(const Node& node) {
  std::string key = canonical_name(identifier_text(node));
  if (identifier_type(node) == ValueType::String) key += '$';
  return key;
}

std::string identifier_display(const Node& node) {
  std::string display = identifier_text(node);
  if (identifier_type(node) == ValueType::String) display += '$';
  return display;
}

long long line_value(const Node& node) {
  double value = 0.0;
  (void)node.getField("value", value);
  return static_cast<long long>(value);
}

int diagnostic_width(const Node& node) {
  const std::size_t size = node.getToken().lexeme.size();
  return size == 0 ? 1 : static_cast<int>(size);
}

struct ArrayContract {
  ValueType elementType = ValueType::Error;
  std::size_t rank = 0;
  const Node* declaration = nullptr;
};

struct FunctionContract {
  ValueType returnType = ValueType::Error;
  std::vector<ValueType> parameterTypes;
  const Node* declaration = nullptr;
};

class SemanticFilter {
public:
  explicit SemanticFilter(::bucle::sem::Context& sem) : sem_(sem) {
    const auto& package = get_bubas_semantic_package();
    for (const auto& name : package.builtinTypes)
      (void)::bucle::sem::helpers::ensureBuiltinType(sem_, name);
    // The generic builtin spelling map does not own BUBAS's `number` name.
    if (!find_type("number"))
      sem_.createType(::bucle::sem::TypeKind::Real, "number");
    numberType_ = find_type("number");
    stringType_ = find_type("string");
    voidType_ = find_type("void");
    errorType_ = find_type("error");
  }

  void run(Node& root) {
    CollectVisitor collector(*this);
    root.traverse(collector);

    ValidateVisitor validator(*this);
    root.traverse(validator);
  }

private:
  struct CollectVisitor final : Node::IVisitor {
    SemanticFilter& filter;
    explicit CollectVisitor(SemanticFilter& filter) : filter(filter) {}
    Action pre(const Node& node, int /*depth*/) override {
      filter.collect(node);
      return Action::Continue;
    }
  };

  struct ValidateVisitor final : Node::IVisitor {
    SemanticFilter& filter;
    explicit ValidateVisitor(SemanticFilter& filter) : filter(filter) {}
    void post(const Node& node, int /*depth*/) override {
      filter.validate(node);
    }
  };

  const ::bucle::sem::Type* find_type(const std::string& name) const {
    for (const auto& type : sem_.types)
      if (type && type->name == name) return type.get();
    return nullptr;
  }

  const ::bucle::sem::Type* semantic_type(ValueType type) const {
    switch (type) {
      case ValueType::Number: return numberType_;
      case ValueType::String: return stringType_;
      case ValueType::Void:   return voidType_;
      case ValueType::Error:  return errorType_;
    }
    return errorType_;
  }

  void stamp(const Node& node, ValueType type) {
    if (type != ValueType::Error && invalidNodes_.count(&node) != 0) {
      inferred_[&node] = ValueType::Error;
      sem_.resolvedType[&node] = errorType_;
      return;
    }
    inferred_[&node] = type;
    sem_.resolvedType[&node] = semantic_type(type);
  }

  ValueType type_of(const Node* node) const {
    if (!node) return ValueType::Error;
    const auto it = inferred_.find(node);
    return it == inferred_.end() ? ValueType::Error : it->second;
  }

  bool is_error(const Node& node) const {
    return type_of(&node) == ValueType::Error;
  }

  void fail(const Node& owner, const Node& at, std::string message) {
    if (reportedAt_.insert(&at).second) {
      sem_.errors.push_back(
          {at.getToken().loc, diagnostic_width(at), std::move(message)});
    }
    invalidNodes_.insert(&owner);
    stamp(owner, ValueType::Error);
  }

  bool require_type(const Node& owner, const Node* value, ValueType expected,
                    const std::string& description) {
    const ValueType actual = type_of(value);
    if (actual == ValueType::Error) {
      stamp(owner, ValueType::Error);
      return false;
    }
    if (actual == expected) return true;
    fail(owner, value ? *value : owner,
         description + " requires " + type_name(expected) + ", got " +
             type_name(actual));
    return false;
  }

  void collect(const Node& node) {
    const std::string kind = node_type_name(node);
    if (kind == "ProgramLineASTNode") {
      const Node* line = child(node, "LINE_NUMBER");
      if (!line) return;
      const long long value = line_value(*line);
      const auto [it, inserted] = lines_.emplace(value, &node);
      if (!inserted) {
        fail(node, *line,
             "duplicate program line " + std::to_string(value));
      }
      return;
    }

    if (kind == "DimStatementASTNode") {
      const Node* ident = child(node, "IDENT");
      if (!ident) return;
      ArrayContract contract;
      contract.elementType = identifier_type(*ident);
      contract.rank = sequence_items(child(node, "DIMENSIONS")).size();
      contract.declaration = &node;
      const std::string key = identifier_key(*ident);
      const auto [it, inserted] = arrays_.emplace(key, contract);
      if (!inserted) {
        const bool conflicts = it->second.rank != contract.rank ||
                               it->second.elementType != contract.elementType;
        fail(node, *ident,
             std::string(conflicts ? "conflicting" : "duplicate") +
                 " array declaration for '" + identifier_display(*ident) + "'");
      }
      return;
    }

    if (kind != "FunctionDeclarationASTNode") return;
    const Node* name = child(node, "NAME");
    if (!name) return;
    FunctionContract contract;
    contract.returnType = identifier_type(*name);
    contract.declaration = &node;
    std::unordered_set<std::string> parameters;
    for (const Node* parameter :
         sequence_items(child(node, "PARAMETERS"))) {
      contract.parameterTypes.push_back(identifier_type(*parameter));
      const std::string key = identifier_key(*parameter);
      if (!parameters.insert(key).second) {
        fail(*parameter, *parameter,
             "duplicate function parameter '" +
                 identifier_display(*parameter) + "'");
      }
    }
    const std::string key = identifier_key(*name);
    const auto [it, inserted] = functions_.emplace(key, contract);
    if (!inserted) {
      const bool conflicts =
          it->second.returnType != contract.returnType ||
          it->second.parameterTypes != contract.parameterTypes;
      fail(node, *name,
           std::string(conflicts ? "conflicting" : "duplicate") +
               " function declaration for '" + identifier_display(*name) + "'");
    }
  }

  void validate(const Node& node) {
    const std::string kind = node_type_name(node);

    // BUCHAR/1-97: a literal past the largest double reads as infinity, and is
    // refused here, where it can be located. A subnormal or underflowing one
    // is its correctly rounded value.
    if (kind == "NumberASTNode") {
      double value = 0.0;
      (void)node.getField("value", value);
      if (std::isinf(value)) {
        fail(node, node,
             "floating-point literal " + scalar(node, "text") +
                 " is out of range (the largest is 1.7976931348623157e308)");
        return;
      }
    }
    if (kind == "NumberASTNode" || kind == "LineNumberASTNode" ||
        kind == "RandomNumberASTNode" || kind == "TimerASTNode" ||
        kind == "TicksASTNode" || kind == "MillisecondsASTNode" ||
        kind == "CommandCountASTNode" || kind == "NumericTypeASTNode") {
      stamp(node, ValueType::Number);
      return;
    }
    if (kind == "StringASTNode" || kind == "StringTypeASTNode") {
      stamp(node, ValueType::String);
      return;
    }
    if (kind == "IdentifierASTNode") {
      stamp(node, identifier_type(node));
      return;
    }
    if (kind == "UnaryOperatorASTNode") {
      const Node* operand = child(node, "OPERAND");
      if (require_type(node, operand, ValueType::Number,
                       "unary operator '" + scalar(node, "oper") + "'"))
        stamp(node, ValueType::Number);
      return;
    }
    if (kind == "BinaryOperatorASTNode") {
      validate_binary(node);
      return;
    }
    if (kind == "NumericUnaryFunctionASTNode") {
      const std::string name = scalar(node, "name");
      if (require_type(node, child(node, "ARG"), ValueType::Number,
                       "builtin '" + name + "'"))
        stamp(node, ValueType::Number);
      return;
    }
    if (kind == "StringArgNumericFunctionASTNode") {
      const std::string name = scalar(node, "name");
      if (require_type(node, child(node, "ARG"), ValueType::String,
                       "builtin '" + name + "'"))
        stamp(node, ValueType::Number);
      return;
    }
    if (kind == "StringUnaryFunctionASTNode") {
      const std::string name = scalar(node, "name");
      if (require_type(node, child(node, "ARG"), ValueType::Number,
                       "builtin '" + name + "$'"))
        stamp(node, ValueType::String);
      return;
    }
    if (kind == "ArrayAccessASTNode") {
      validate_array_access(node);
      return;
    }
    if (kind == "StringSliceASTNode") {
      validate_string_slice(node);
      return;
    }
    if (kind == "FunctionCallASTNode") {
      validate_function_call(node);
      return;
    }
    if (kind == "AssignmentASTNode") {
      validate_assignment(node);
      return;
    }
    if (kind == "IfStatementASTNode") {
      if (require_type(node, child(node, "CONDITION"), ValueType::Number,
                       "IF condition"))
        stamp(node, ValueType::Void);
      return;
    }
    if (kind == "ForStatementASTNode") {
      validate_for(node);
      return;
    }
    if (kind == "NextStatementASTNode") {
      if (require_type(node, child(node, "VARIABLE"), ValueType::Number,
                       "NEXT variable"))
        stamp(node, ValueType::Void);
      return;
    }
    if (kind == "InputStatementASTNode") {
      const ValueType target = type_of(child(node, "TARGET"));
      if (target == ValueType::Number || target == ValueType::String)
        stamp(node, ValueType::Void);
      else
        stamp(node, ValueType::Error);
      return;
    }
    if (kind == "DimStatementASTNode") {
      validate_dim(node);
      return;
    }
    if (kind == "FunctionDeclarationASTNode") {
      validate_function_declaration(node);
      return;
    }
    if (kind == "GotoStatementASTNode" || kind == "GosubStatementASTNode") {
      validate_jump(node, kind == "GotoStatementASTNode" ? "GOTO" : "GOSUB");
      return;
    }
    if (kind == "PrintExpressionItemASTNode") {
      const ValueType expression = type_of(child(node, "EXPRESSION"));
      stamp(node, expression == ValueType::Error ? ValueType::Error
                                                 : ValueType::Void);
      return;
    }
    if (kind == "ProgramBlockASTNode" || kind == "ProgramLineASTNode" ||
        kind == "PrintStatementASTNode" ||
        kind == "PrintSeparatorItemASTNode" ||
        kind == "ReturnStatementASTNode" ||
        kind == "StopStatementASTNode") {
      if (!is_error(node)) stamp(node, ValueType::Void);
    }
  }

  void validate_binary(const Node& node) {
    const Node* lhsNode = child(node, "LHS");
    const Node* rhsNode = child(node, "RHS");
    const ValueType lhs = type_of(lhsNode);
    const ValueType rhs = type_of(rhsNode);
    if (lhs == ValueType::Error || rhs == ValueType::Error) {
      stamp(node, ValueType::Error);
      return;
    }

    const std::string oper = canonical_name(scalar(node, "oper"));
    if (oper == "+") {
      if (lhs == rhs && (lhs == ValueType::Number || lhs == ValueType::String)) {
        stamp(node, lhs);
        return;
      }
    } else if (oper == "=" || oper == "<>" || oper == "<" ||
               oper == "<=" || oper == ">" || oper == ">=") {
      if (lhs == rhs && (lhs == ValueType::Number || lhs == ValueType::String)) {
        stamp(node, ValueType::Number);
        return;
      }
    } else if (oper == "-" || oper == "*" || oper == "/" ||
               oper == "^" || oper == "and" || oper == "or") {
      if (lhs == ValueType::Number && rhs == ValueType::Number) {
        stamp(node, ValueType::Number);
        return;
      }
    }

    fail(node, node,
         "operator '" + scalar(node, "oper") + "' does not accept " +
             type_name(lhs) + " and " + type_name(rhs) + " operands");
  }

  void validate_array_access(const Node& node) {
    const Node* base = child(node, "ARRAY_VAR");
    const std::vector<const Node*> indices =
        sequence_items(child(node, "INDEX"));
    for (const Node* index : indices) {
      if (type_of(index) == ValueType::Error) {
        stamp(node, ValueType::Error);
        return;
      }
      if (type_of(index) != ValueType::Number) {
        fail(node, *index,
             "array or string index requires number, got " +
                 std::string(type_name(type_of(index))));
        return;
      }
    }

    if (base && node_type_name(*base) == "IdentifierASTNode") {
      const auto found = arrays_.find(identifier_key(*base));
      if (found != arrays_.end()) {
        if (indices.size() != found->second.rank) {
          fail(node, node,
               "array '" + identifier_display(*base) + "' expects " +
                   std::to_string(found->second.rank) + " index(es), got " +
                   std::to_string(indices.size()));
          return;
        }
        stamp(node, found->second.elementType);
        return;
      }
    }

    if (type_of(base) == ValueType::String && indices.size() == 1) {
      stamp(node, ValueType::String);
      return;
    }
    if (base && node_type_name(*base) == "IdentifierASTNode") {
      fail(node, *base,
           "undefined array '" + identifier_display(*base) + "'");
      return;
    }
    fail(node, node, "subscripted value is not an array or string");
  }

  void validate_string_slice(const Node& node) {
    bool valid = require_type(node, child(node, "STRING"), ValueType::String,
                              "string slice operand");
    if (const Node* from = child(node, "FROM"))
      valid = require_type(node, from, ValueType::Number,
                           "string slice lower bound") && valid;
    if (const Node* to = child(node, "TO_BOUND"))
      valid = require_type(node, to, ValueType::Number,
                           "string slice upper bound") && valid;
    if (valid) stamp(node, ValueType::String);
  }

  void validate_function_call(const Node& node) {
    const Node* callee = child(node, "CALLEE");
    if (!callee) {
      stamp(node, ValueType::Error);
      return;
    }
    const auto found = functions_.find(identifier_key(*callee));
    if (found == functions_.end()) {
      fail(node, *callee,
           "undefined function '" + identifier_display(*callee) + "'");
      return;
    }

    const std::vector<const Node*> arguments =
        sequence_items(child(node, "ARGUMENTS"));
    if (arguments.size() != found->second.parameterTypes.size()) {
      fail(node, *callee,
           "function '" + identifier_display(*callee) + "' expects " +
               std::to_string(found->second.parameterTypes.size()) +
               " argument(s), got " + std::to_string(arguments.size()));
      return;
    }
    for (std::size_t index = 0; index < arguments.size(); ++index) {
      const ValueType actual = type_of(arguments[index]);
      const ValueType expected = found->second.parameterTypes[index];
      if (actual == ValueType::Error) {
        stamp(node, ValueType::Error);
        return;
      }
      if (actual != expected) {
        fail(node, *arguments[index],
             "argument " + std::to_string(index + 1) + " of function '" +
                 identifier_display(*callee) + "' requires " +
                 type_name(expected) + ", got " + type_name(actual));
        return;
      }
    }
    stamp(node, found->second.returnType);
  }

  void validate_assignment(const Node& node) {
    const Node* target = child(node, "TARGET");
    const Node* value = child(node, "VALUE");
    const ValueType targetType = type_of(target);
    const ValueType valueType = type_of(value);
    if (targetType == ValueType::Error || valueType == ValueType::Error) {
      stamp(node, ValueType::Error);
      return;
    }
    if (targetType != valueType) {
      std::string targetName = "assignment target";
      if (target && node_type_name(*target) == "IdentifierASTNode")
        targetName = "'" + identifier_display(*target) + "'";
      else if (target && node_type_name(*target) == "ArrayAccessASTNode") {
        if (const Node* base = child(*target, "ARRAY_VAR"))
          targetName = "array element '" + identifier_display(*base) + "'";
      }
      fail(node, value ? *value : node,
           "cannot assign " + std::string(type_name(valueType)) + " to " +
               type_name(targetType) + " " + targetName);
      return;
    }
    stamp(node, ValueType::Void);
  }

  void validate_for(const Node& node) {
    bool valid = require_type(node, child(node, "VARIABLE"), ValueType::Number,
                              "FOR variable");
    valid = require_type(node, child(node, "FROM"), ValueType::Number,
                         "FOR initial value") && valid;
    valid = require_type(node, child(node, "TO"), ValueType::Number,
                         "FOR limit") && valid;
    if (const Node* step = child(node, "STEP"))
      valid = require_type(node, step, ValueType::Number,
                           "FOR step") && valid;
    if (valid) stamp(node, ValueType::Void);
  }

  void validate_dim(const Node& node) {
    bool valid = !is_error(node);
    for (const Node* dimension :
         sequence_items(child(node, "DIMENSIONS"))) {
      valid = require_type(node, dimension, ValueType::Number,
                           "array dimension") && valid;
    }
    if (valid) stamp(node, ValueType::Void);
  }

  void validate_function_declaration(const Node& node) {
    if (is_error(node)) return;
    const Node* name = child(node, "NAME");
    const Node* body = child(node, "BODY");
    if (!name || !body) {
      stamp(node, ValueType::Error);
      return;
    }
    const ValueType expected = identifier_type(*name);
    const ValueType actual = type_of(body);
    if (actual == ValueType::Error) {
      stamp(node, ValueType::Error);
      return;
    }
    if (actual != expected) {
      fail(node, *body,
           "function '" + identifier_display(*name) + "' must return " +
               type_name(expected) + ", got " + type_name(actual));
      return;
    }
    stamp(node, ValueType::Void);
  }

  void validate_jump(const Node& node, const char* statement) {
    const Node* target = child(node, "TARGET");
    if (!target) {
      stamp(node, ValueType::Error);
      return;
    }
    const long long value = line_value(*target);
    if (lines_.count(value) == 0) {
      fail(node, *target,
           std::string(statement) + " target line " + std::to_string(value) +
               " does not exist");
      return;
    }
    stamp(node, ValueType::Void);
  }

  ::bucle::sem::Context& sem_;
  const ::bucle::sem::Type* numberType_ = nullptr;
  const ::bucle::sem::Type* stringType_ = nullptr;
  const ::bucle::sem::Type* voidType_ = nullptr;
  const ::bucle::sem::Type* errorType_ = nullptr;
  std::unordered_map<const Node*, ValueType> inferred_;
  std::unordered_set<const Node*> invalidNodes_;
  std::unordered_set<const Node*> reportedAt_;
  std::unordered_map<long long, const Node*> lines_;
  std::unordered_map<std::string, ArrayContract> arrays_;
  std::unordered_map<std::string, FunctionContract> functions_;
};

} // namespace

bool BubasSemanticFilterPass::run(
    ::bucle::ast::BaseASTNode& root,
    ::bucle::passes::ASTPassContext& ctx) {
  if (!ctx.sem) return true;
  ctx.sem->languageKey = "bubas";
  SemanticFilter filter(*ctx.sem);
  filter.run(root);
  return ctx.sem->errors.empty();
}

void BubasSemanticFilterPass::registerFactory() {
  ::bucle::passes::registerAstPassFactory(
      "bubas_semantic_filter",
      []() { return std::make_unique<BubasSemanticFilterPass>(); });
}

} // namespace bucle::langs::bubas::sem
