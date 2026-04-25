// =============================================
// File: languages\pascalli\sem\src\json_hooks.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/sem/json_hooks.hpp>

#include <bucle/langs/pascalli/ast/pascalli_constants.hpp>
#include <bucle/langs/pascalli/ast/pascalli_declarations.hpp>
#include <bucle/langs/pascalli/ast/pascalli_parameters.hpp>
#include <bucle/langs/pascalli/ast/pascalli_procedures.hpp>
#include <bucle/langs/pascalli/ast/pascalli_types.hpp>
#include <bucle/langs/pascalli/ast/pascalli_values.hpp>
#include <bucle/langs/pascalli/ast/pascalli_variables.hpp>

#include <bucle/sem/hook_registry.hpp>
#include <bucle/sem/names.hpp>

#include <cmath>
#include <string>
#include <utility>
#include <vector>

#include <nlohmann/json.hpp>

namespace bucle::langs::pascalli::sem {
namespace {

using bucle::langs::pascalli::ast::ConstDeclarationItemASTNode;
using bucle::langs::pascalli::ast::FunctionCallASTNode;
using bucle::langs::pascalli::ast::FunctionDeclarationASTNode;
using bucle::langs::pascalli::ast::IdentifierASTNode;
using bucle::langs::pascalli::ast::NumberASTNode;
using bucle::langs::pascalli::ast::ParamDeclarationBlockASTNode;
using bucle::langs::pascalli::ast::ParamDeclarationItemASTNode;
using bucle::langs::pascalli::ast::ProcedureDeclarationASTNode;
using bucle::langs::pascalli::ast::SequenceItemASTNode;
using bucle::langs::pascalli::ast::TypeSpecificationItemASTNode;
using bucle::langs::pascalli::ast::VarDeclarationItemASTNode;

const bool kPascalliIdentifiersCaseSensitive = true;

std::string canonical_identifier(std::string_view text) {
  return ::bucle::sem::canonicalize_name(text, kPascalliIdentifiersCaseSensitive);
}

template <class Fn>
void for_each_sequence_item(const ::bucle::ast::BaseASTNode* head, Fn&& fn) {
  const auto* item = dynamic_cast<const SequenceItemASTNode*>(head);
  while (item) {
    if (const auto* node = item->get_ITEM()) {
      fn(*node);
    }
    item = dynamic_cast<const SequenceItemASTNode*>(item->get_NEXT());
  }
}

::bucle::sem::Type* ensure_type(::bucle::sem::Context& sem,
                                ::bucle::sem::TypeKind kind,
                                const std::string& name) {
  for (const auto& type : sem.types) {
    if (type && type->kind == kind && type->name == name) {
      return type.get();
    }
  }
  return sem.createType(kind, name);
}

::bucle::sem::Type* ensure_scalar_type(::bucle::sem::Context& sem,
                                       ::bucle::sem::TypeKind kind) {
  switch (kind) {
    case ::bucle::sem::TypeKind::Void:
      return ensure_type(sem, kind, "void");
    case ::bucle::sem::TypeKind::Integer:
      return ensure_type(sem, kind, "integer");
    case ::bucle::sem::TypeKind::Real:
      return ensure_type(sem, kind, "real");
    case ::bucle::sem::TypeKind::Boolean:
      return ensure_type(sem, kind, "boolean");
    case ::bucle::sem::TypeKind::String:
      return ensure_type(sem, kind, "string");
    case ::bucle::sem::TypeKind::Error:
    default:
      return ensure_type(sem, ::bucle::sem::TypeKind::Error, "error");
  }
}

const ::bucle::sem::Type* declared_type_from_spec(::bucle::sem::Context& sem,
                                                  const ::bucle::ast::BaseASTNode* node) {
  const auto* spec = dynamic_cast<const TypeSpecificationItemASTNode*>(node);
  if (!spec) {
    return ensure_scalar_type(sem, ::bucle::sem::TypeKind::Error);
  }

  const std::string key = canonical_identifier(spec->get_tname());
  if (key == "integer") return ensure_scalar_type(sem, ::bucle::sem::TypeKind::Integer);
  if (key == "real") return ensure_scalar_type(sem, ::bucle::sem::TypeKind::Real);
  if (key == "boolean") return ensure_scalar_type(sem, ::bucle::sem::TypeKind::Boolean);
  if (key == "string") return ensure_scalar_type(sem, ::bucle::sem::TypeKind::String);
  return ensure_scalar_type(sem, ::bucle::sem::TypeKind::Error);
}

const ::bucle::sem::Type* node_type(const ::bucle::sem::Context& sem,
                                    const ::bucle::ast::BaseASTNode* node) {
  if (!node) return nullptr;
  auto it = sem.resolvedType.find(node);
  if (it == sem.resolvedType.end()) return nullptr;
  return it->second;
}

void set_symbol_type_for_identifiers(::bucle::sem::Context& sem,
                                     const ::bucle::ast::BaseASTNode* head,
                                     const ::bucle::sem::Type* type) {
  for_each_sequence_item(head, [&](const ::bucle::ast::BaseASTNode& node) {
    const auto* ident = dynamic_cast<const IdentifierASTNode*>(&node);
    if (!ident) return;

    auto it = sem.resolvedSymbol.find(ident);
    if (it == sem.resolvedSymbol.end() || !it->second) return;

    auto* symbol = const_cast<::bucle::sem::Symbol*>(it->second);
    symbol->declaredType = type;
    sem.resolvedType[ident] = type;
  });
}

std::vector<const ::bucle::sem::Type*> collect_parameter_types(const ::bucle::sem::Context& sem,
                                                               const ::bucle::ast::BaseASTNode* paramsNode) {
  std::vector<const ::bucle::sem::Type*> params;
  const auto* block = dynamic_cast<const ParamDeclarationBlockASTNode*>(paramsNode);
  if (!block) return params;

  for_each_sequence_item(block->get_PARAMETERS(), [&](const ::bucle::ast::BaseASTNode& node) {
    const auto* item = dynamic_cast<const ParamDeclarationItemASTNode*>(&node);
    if (!item) return;

    const ::bucle::sem::Type* type = node_type(sem, item->get_TYPE());
    if (!type) return;

    for_each_sequence_item(item->get_IDENTIFIERS(), [&](const ::bucle::ast::BaseASTNode& identNode) {
      const auto* ident = dynamic_cast<const IdentifierASTNode*>(&identNode);
      if (!ident) return;
      auto it = sem.resolvedSymbol.find(ident);
      if (it == sem.resolvedSymbol.end() || !it->second) return;
      params.push_back(type);
    });
  });

  return params;
}

::bucle::sem::Type* ensure_routine_type(::bucle::sem::Context& sem,
                                        ::bucle::sem::TypeKind kind,
                                        const std::vector<const ::bucle::sem::Type*>& params) {
  const std::string name =
    kind == ::bucle::sem::TypeKind::Function ? "function" : "procedure";

  for (const auto& type : sem.types) {
    if (!type) continue;
    if (type->kind != kind || type->name != name) continue;
    if (type->params == params) return type.get();
  }

  auto* type = sem.createType(kind, name);
  type->params = params;
  return type;
}

const ::bucle::sem::Type* routine_return_type(const ::bucle::sem::Type* type) {
  if (!type) return nullptr;
  if (type->kind == ::bucle::sem::TypeKind::Function && !type->params.empty()) {
    return type->params.front();
  }
  if (type->kind == ::bucle::sem::TypeKind::Procedure) {
    return nullptr;
  }
  return type;
}

bool looks_integral_number(double value) {
  return std::floor(value) == value;
}

bool hook_resolve_type_specification(::bucle::sem::Context& sem,
                                     const ::bucle::ast::BaseASTNode& node,
                                     const nlohmann::json& package,
                                     std::string& err) {
  (void)package;
  (void)err;
  sem.resolvedType[&node] = declared_type_from_spec(sem, &node);
  return true;
}

bool hook_infer_number_literal_type(::bucle::sem::Context& sem,
                                    const ::bucle::ast::BaseASTNode& node,
                                    const nlohmann::json& package,
                                    std::string& err) {
  (void)package;
  const auto* num = dynamic_cast<const NumberASTNode*>(&node);
  if (!num) {
    err = "pascalli.infer_number_literal_type expects NumberASTNode.";
    return false;
  }

  const bool isIntegral = looks_integral_number(num->get_value());
  sem.resolvedType[&node] = isIntegral
    ? ensure_scalar_type(sem, ::bucle::sem::TypeKind::Integer)
    : ensure_scalar_type(sem, ::bucle::sem::TypeKind::Real);

  ::bucle::sem::ConstValue value;
  if (isIntegral) {
    value.kind = ::bucle::sem::ConstValue::Kind::Int;
    value.intValue = static_cast<long long>(num->get_value());
  } else {
    value.kind = ::bucle::sem::ConstValue::Kind::Real;
    value.realValue = num->get_value();
  }
  sem.constValue[&node] = value;
  return true;
}

bool hook_assign_declared_type_to_identifier_sequence(::bucle::sem::Context& sem,
                                                      const ::bucle::ast::BaseASTNode& node,
                                                      const nlohmann::json& package,
                                                      std::string& err) {
  (void)package;
  (void)err;
  const ::bucle::sem::Type* type = node_type(sem, &node);
  if (!type) {
    type = ensure_scalar_type(sem, ::bucle::sem::TypeKind::Error);
  }
  set_symbol_type_for_identifiers(sem, &node, type);
  return true;
}

bool hook_resolve_parameter_declaration_item(::bucle::sem::Context& sem,
                                             const ::bucle::ast::BaseASTNode& node,
                                             const nlohmann::json& package,
                                             std::string& err) {
  (void)package;
  const auto* params = dynamic_cast<const ParamDeclarationItemASTNode*>(&node);
  if (!params) {
    err = "pascalli.resolve_parameter_declaration_item expects ParamDeclarationItemASTNode.";
    return false;
  }

  const ::bucle::sem::Type* type = node_type(sem, params->get_TYPE());
  if (!type) type = ensure_scalar_type(sem, ::bucle::sem::TypeKind::Error);

  sem.resolvedType[&node] = type;
  set_symbol_type_for_identifiers(sem, params->get_IDENTIFIERS(), type);
  return true;
}

bool hook_resolve_variable_declaration_item(::bucle::sem::Context& sem,
                                            const ::bucle::ast::BaseASTNode& node,
                                            const nlohmann::json& package,
                                            std::string& err) {
  (void)package;
  const auto* vars = dynamic_cast<const VarDeclarationItemASTNode*>(&node);
  if (!vars) {
    err = "pascalli.resolve_variable_declaration_item expects VarDeclarationItemASTNode.";
    return false;
  }

  const ::bucle::sem::Type* type = node_type(sem, vars->get_TYPE());
  if (!type) type = ensure_scalar_type(sem, ::bucle::sem::TypeKind::Error);

  sem.resolvedType[&node] = type;
  set_symbol_type_for_identifiers(sem, vars->get_IDENTIFIERS(), type);
  return true;
}

bool hook_propagate_const_declaration_value(::bucle::sem::Context& sem,
                                            const ::bucle::ast::BaseASTNode& node,
                                            const nlohmann::json& package,
                                            std::string& err) {
  (void)package;
  const auto* cnst = dynamic_cast<const ConstDeclarationItemASTNode*>(&node);
  if (!cnst) {
    err = "pascalli.propagate_const_declaration_value expects ConstDeclarationItemASTNode.";
    return false;
  }

  const ::bucle::sem::Type* type = node_type(sem, cnst->get_VALUE());
  if (!type) type = ensure_scalar_type(sem, ::bucle::sem::TypeKind::Error);
  sem.resolvedType[&node] = type;

  const auto* ident = dynamic_cast<const IdentifierASTNode*>(cnst->get_IDENT());
  if (!ident) return true;

  auto it = sem.resolvedSymbol.find(ident);
  if (it != sem.resolvedSymbol.end() && it->second) {
    auto* symbol = const_cast<::bucle::sem::Symbol*>(it->second);
    symbol->declaredType = type;
  }

  auto valueIt = sem.constValue.find(cnst->get_VALUE());
  if (valueIt != sem.constValue.end()) {
    sem.constValue[ident] = valueIt->second;
  }
  return true;
}

bool hook_resolve_identifier_type(::bucle::sem::Context& sem,
                                  const ::bucle::ast::BaseASTNode& node,
                                  const nlohmann::json& package,
                                  std::string& err) {
  (void)package;
  const auto* ident = dynamic_cast<const IdentifierASTNode*>(&node);
  if (!ident) {
    err = "pascalli.resolve_identifier_type expects IdentifierASTNode.";
    return false;
  }

  auto it = sem.resolvedSymbol.find(ident);
  if (it != sem.resolvedSymbol.end() && it->second) {
    const auto* symbol = it->second;
    const ::bucle::sem::Type* errorType =
      ensure_scalar_type(sem, ::bucle::sem::TypeKind::Error);
    sem.resolvedType[&node] = symbol->declaredType ? symbol->declaredType : errorType;

    const bool mutableLvalue =
      symbol->isMutable &&
      symbol->kind != ::bucle::sem::SymbolKind::Builtin &&
      symbol->kind != ::bucle::sem::SymbolKind::Procedure &&
      symbol->kind != ::bucle::sem::SymbolKind::Function;

    sem.valueCategory[&node] =
      mutableLvalue ? ::bucle::sem::ValueCategory::LValue
                    : ::bucle::sem::ValueCategory::RValue;
    return true;
  }

  sem.resolvedType[&node] = ensure_scalar_type(sem, ::bucle::sem::TypeKind::Error);
  sem.valueCategory[&node] = ::bucle::sem::ValueCategory::Invalid;
  return true;
}

bool hook_build_procedure_type(::bucle::sem::Context& sem,
                               const ::bucle::ast::BaseASTNode& node,
                               const nlohmann::json& package,
                               std::string& err) {
  (void)package;
  const auto* proc = dynamic_cast<const ProcedureDeclarationASTNode*>(&node);
  if (!proc) {
    err = "pascalli.build_procedure_type expects ProcedureDeclarationASTNode.";
    return false;
  }

  std::vector<const ::bucle::sem::Type*> params =
    collect_parameter_types(sem, proc->get_PARAMETERS());
  const ::bucle::sem::Type* type =
    ensure_routine_type(sem, ::bucle::sem::TypeKind::Procedure, params);
  sem.resolvedType[&node] = type;

  const auto* ident = dynamic_cast<const IdentifierASTNode*>(proc->get_IDENT());
  if (!ident) return true;

  auto it = sem.resolvedSymbol.find(ident);
  if (it != sem.resolvedSymbol.end() && it->second) {
    auto* symbol = const_cast<::bucle::sem::Symbol*>(it->second);
    symbol->declaredType = type;
    sem.resolvedType[ident] = type;
  }
  return true;
}

bool hook_build_function_type(::bucle::sem::Context& sem,
                              const ::bucle::ast::BaseASTNode& node,
                              const nlohmann::json& package,
                              std::string& err) {
  (void)package;
  const auto* fn = dynamic_cast<const FunctionDeclarationASTNode*>(&node);
  if (!fn) {
    err = "pascalli.build_function_type expects FunctionDeclarationASTNode.";
    return false;
  }

  const ::bucle::sem::Type* result = node_type(sem, fn->get_RETURNTYPE());
  if (!result) result = ensure_scalar_type(sem, ::bucle::sem::TypeKind::Error);

  std::vector<const ::bucle::sem::Type*> params;
  params.push_back(result);
  std::vector<const ::bucle::sem::Type*> paramTypes =
    collect_parameter_types(sem, fn->get_PARAMETERS());
  params.insert(params.end(), paramTypes.begin(), paramTypes.end());

  const ::bucle::sem::Type* type =
    ensure_routine_type(sem, ::bucle::sem::TypeKind::Function, params);
  sem.resolvedType[&node] = type;

  const auto* ident = dynamic_cast<const IdentifierASTNode*>(fn->get_IDENT());
  if (!ident) return true;

  auto it = sem.resolvedSymbol.find(ident);
  if (it != sem.resolvedSymbol.end() && it->second) {
    auto* symbol = const_cast<::bucle::sem::Symbol*>(it->second);
    symbol->declaredType = type;
    sem.resolvedType[ident] = type;
  }
  return true;
}

bool hook_resolve_function_call_type(::bucle::sem::Context& sem,
                                     const ::bucle::ast::BaseASTNode& node,
                                     const nlohmann::json& package,
                                     std::string& err) {
  (void)package;
  const auto* call = dynamic_cast<const FunctionCallASTNode*>(&node);
  if (!call) {
    err = "pascalli.resolve_function_call_type expects FunctionCallASTNode.";
    return false;
  }

  const ::bucle::sem::Type* type =
    ensure_scalar_type(sem, ::bucle::sem::TypeKind::Error);
  const auto* callee = dynamic_cast<const IdentifierASTNode*>(call->get_CALLEE());
  if (callee) {
    auto it = sem.resolvedSymbol.find(callee);
    if (it != sem.resolvedSymbol.end() && it->second) {
      const ::bucle::sem::Type* rt = routine_return_type(it->second->declaredType);
      if (rt) type = rt;
    }
  }

  sem.resolvedType[&node] = type;
  return true;
}

} // namespace

void register_pascalli_semantic_json_hooks() {
  ::bucle::sem::registerSemanticHook("pascalli.resolve_type_specification",
                                     &hook_resolve_type_specification);
  ::bucle::sem::registerSemanticHook("pascalli.infer_number_literal_type",
                                     &hook_infer_number_literal_type);
  ::bucle::sem::registerSemanticHook("pascalli.assign_declared_type_to_identifier_sequence",
                                     &hook_assign_declared_type_to_identifier_sequence);
  ::bucle::sem::registerSemanticHook("pascalli.resolve_parameter_declaration_item",
                                     &hook_resolve_parameter_declaration_item);
  ::bucle::sem::registerSemanticHook("pascalli.resolve_variable_declaration_item",
                                     &hook_resolve_variable_declaration_item);
  ::bucle::sem::registerSemanticHook("pascalli.propagate_const_declaration_value",
                                     &hook_propagate_const_declaration_value);
  ::bucle::sem::registerSemanticHook("pascalli.resolve_identifier_type",
                                     &hook_resolve_identifier_type);
  ::bucle::sem::registerSemanticHook("pascalli.build_procedure_type",
                                     &hook_build_procedure_type);
  ::bucle::sem::registerSemanticHook("pascalli.build_function_type",
                                     &hook_build_function_type);
  ::bucle::sem::registerSemanticHook("pascalli.resolve_function_call_type",
                                     &hook_resolve_function_call_type);
}

} // namespace bucle::langs::pascalli::sem
