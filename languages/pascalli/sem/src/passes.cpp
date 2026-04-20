// =============================================
// File: languages\pascalli\sem\src\passes.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/sem/passes.hpp>

#include <bucle/langs/pascalli/ast/pascalli_constants.hpp>
#include <bucle/langs/pascalli/ast/pascalli_declarations.hpp>
#include <bucle/langs/pascalli/ast/pascalli_labels.hpp>
#include <bucle/langs/pascalli/ast/pascalli_parameters.hpp>
#include <bucle/langs/pascalli/ast/pascalli_procedures.hpp>
#include <bucle/langs/pascalli/ast/pascalli_statements.hpp>
#include <bucle/langs/pascalli/ast/pascalli_types.hpp>
#include <bucle/langs/pascalli/ast/pascalli_values.hpp>
#include <bucle/langs/pascalli/ast/pascalli_variables.hpp>
#include <bucle/langs/pascalli/ast/pascalli_arithmetic.hpp>

#include <bucle/passes/ast_pass.hpp>
#include <bucle/passes/registry.hpp>

#include <bucle/sem/builtin.hpp>
#include <bucle/sem/context.hpp>
#include <bucle/sem/names.hpp>

#include <memory>
#include <cmath>
#include <string>
#include <utility>
#include <vector>

namespace bucle::langs::pascalli::sem {
namespace {

using bucle::langs::pascalli::ast::BinaryOperatorASTNode;
using bucle::langs::pascalli::ast::BooleanASTNode;
using bucle::langs::pascalli::ast::CompoundStatementASTNode;
using bucle::langs::pascalli::ast::ConstDeclarationItemASTNode;
using bucle::langs::pascalli::ast::FunctionCallASTNode;
using bucle::langs::pascalli::ast::FunctionDeclarationASTNode;
using bucle::langs::pascalli::ast::IdentifierASTNode;
using bucle::langs::pascalli::ast::LabelDeclarationBlockASTNode;
using bucle::langs::pascalli::ast::ParamDeclarationBlockASTNode;
using bucle::langs::pascalli::ast::ParamDeclarationItemASTNode;
using bucle::langs::pascalli::ast::ProcedureCallStatementASTNode;
using bucle::langs::pascalli::ast::ProcedureDeclarationASTNode;
using bucle::langs::pascalli::ast::ProgramDeclarationASTNode;
using bucle::langs::pascalli::ast::SequenceItemASTNode;
using bucle::langs::pascalli::ast::StringASTNode;
using bucle::langs::pascalli::ast::TypeSpecificationItemASTNode;
using bucle::langs::pascalli::ast::UnaryOperatorASTNode;
using bucle::langs::pascalli::ast::VarDeclarationItemASTNode;
using bucle::langs::pascalli::ast::NumberASTNode;

static constexpr bool kPascalliIdentifiersCaseSensitive = true;

static std::string canonical_identifier(std::string_view text) {
  return bucle::sem::canonicalize_name(text, kPascalliIdentifiersCaseSensitive);
}

static std::string canonical_operator(std::string_view text) {
  return bucle::sem::canonicalize_name(text, /*case_sensitive=*/false);
}

template <class Fn>
static void for_each_sequence_item(const bucle::ast::BaseASTNode* head, Fn&& fn) {
  const SequenceItemASTNode* item = dynamic_cast<const SequenceItemASTNode*>(head);
  while (item) {
    if (const auto* node = item->get_ITEM()) {
      fn(*node);
    }
    item = dynamic_cast<const SequenceItemASTNode*>(item->get_NEXT());
  }
}

static bucle::sem::BuiltinKind builtin_from_name(const std::string& name) {
  const std::string key = canonical_operator(name);
  if (key == "write") return bucle::sem::BuiltinKind::Write;
  if (key == "writeln") return bucle::sem::BuiltinKind::WriteLn;
  if (key == "read") return bucle::sem::BuiltinKind::Read;
  if (key == "readln") return bucle::sem::BuiltinKind::ReadLn;
  return bucle::sem::BuiltinKind::None;
}

static const bucle::sem::Symbol* ensure_builtin_symbol(bucle::sem::Context& sem,
                                                       const std::string& name) {
  if (!sem.globalScope) {
    sem.createScope(bucle::sem::ScopeKind::Global);
  }

  auto* global = const_cast<bucle::sem::Scope*>(sem.globalScope);
  const std::string key = canonical_identifier(name);
  auto it = global->names.find(key);
  if (it != global->names.end()) return it->second;

  auto* symbol = sem.createSymbol(bucle::sem::SymbolKind::Builtin, name);
  symbol->scope = global;
  global->names.emplace(key, symbol);
  return symbol;
}

static const bucle::sem::Scope* scope_for_node(const bucle::sem::Context& sem,
                                               const bucle::ast::BaseASTNode& node) {
  auto it = sem.owningScope.find(&node);
  if (it != sem.owningScope.end()) return it->second;
  return sem.globalScope;
}

static const bucle::sem::Scope* declaration_scope_for_routine(const bucle::sem::Context& sem,
                                                              const bucle::ast::BaseASTNode& node) {
  const bucle::sem::Scope* scope = scope_for_node(sem, node);
  if (scope && scope->parent) return scope->parent;
  return sem.globalScope;
}

static const bucle::sem::Symbol* lookup_symbol(const bucle::sem::Scope* scope,
                                               const std::string& name) {
  const std::string key = canonical_identifier(name);
  const bucle::sem::Scope* current = scope;
  while (current) {
    auto it = current->names.find(key);
    if (it != current->names.end()) return it->second;
    current = current->parent;
  }
  return nullptr;
}

static bool is_declaration_role(const std::string& role) {
  return role == "program_name" ||
         role == "procedure_name" ||
         role == "function_name" ||
         role == "variable_declaration" ||
         role == "parameter" ||
         role == "const_declaration" ||
         role == "label_declaration";
}

static const bucle::sem::Symbol* declare_symbol(bucle::sem::Context& sem,
                                                const bucle::sem::Scope* scope,
                                                bucle::sem::SymbolKind kind,
                                                const std::string& name,
                                                const bucle::ast::BaseASTNode* decl_node,
                                                bool is_mutable) {
  if (!scope) return nullptr;

  auto* writable_scope = const_cast<bucle::sem::Scope*>(scope);
  const std::string key = canonical_identifier(name);
  auto it = writable_scope->names.find(key);
  if (it != writable_scope->names.end()) return it->second;

  bucle::sem::Symbol* symbol = sem.createSymbol(kind, name);
  symbol->declNode = decl_node;
  symbol->scope = scope;
  symbol->isMutable = is_mutable;
  writable_scope->names.emplace(key, symbol);
  return symbol;
}

static void record_decl_identifier(bucle::sem::Context& sem,
                                   const IdentifierASTNode& ident,
                                   const bucle::sem::Symbol* symbol) {
  if (!symbol) return;
  sem.resolvedSymbol[&ident] = symbol;
}

static void collect_declared_identifiers(bucle::sem::Context& sem,
                                         const bucle::ast::BaseASTNode* head,
                                         const bucle::sem::Scope* scope,
                                         bucle::sem::SymbolKind kind,
                                         bool is_mutable) {
  for_each_sequence_item(head, [&](const bucle::ast::BaseASTNode& node) {
    const auto* ident = dynamic_cast<const IdentifierASTNode*>(&node);
    if (!ident) return;

    const bucle::sem::Symbol* symbol =
      declare_symbol(sem, scope, kind, ident->get_identifier(), ident, is_mutable);
    record_decl_identifier(sem, *ident, symbol);
  });
}

static bucle::sem::Type* ensure_type(bucle::sem::Context& sem,
                                     bucle::sem::TypeKind kind,
                                     const std::string& name) {
  for (const auto& type : sem.types) {
    if (type && type->kind == kind && type->name == name) {
      return type.get();
    }
  }
  return sem.createType(kind, name);
}

static bucle::sem::Type* ensure_scalar_type(bucle::sem::Context& sem, bucle::sem::TypeKind kind) {
  switch (kind) {
    case bucle::sem::TypeKind::Void:
      return ensure_type(sem, kind, "void");
    case bucle::sem::TypeKind::Integer:
      return ensure_type(sem, kind, "integer");
    case bucle::sem::TypeKind::Real:
      return ensure_type(sem, kind, "real");
    case bucle::sem::TypeKind::Boolean:
      return ensure_type(sem, kind, "boolean");
    case bucle::sem::TypeKind::String:
      return ensure_type(sem, kind, "string");
    case bucle::sem::TypeKind::Error:
    default:
      return ensure_type(sem, bucle::sem::TypeKind::Error, "error");
  }
}

static bucle::sem::Type* ensure_routine_type(bucle::sem::Context& sem,
                                             bucle::sem::TypeKind kind,
                                             const std::vector<const bucle::sem::Type*>& params) {
  const std::string name = kind == bucle::sem::TypeKind::Function ? "function" : "procedure";

  for (const auto& type : sem.types) {
    if (!type) continue;
    if (type->kind != kind || type->name != name) continue;
    if (type->params == params) return type.get();
  }

  bucle::sem::Type* type = sem.createType(kind, name);
  type->params = params;
  return type;
}

static const bucle::sem::Type* declared_type_from_spec(bucle::sem::Context& sem,
                                                       const bucle::ast::BaseASTNode* node) {
  const auto* spec = dynamic_cast<const TypeSpecificationItemASTNode*>(node);
  if (!spec) return ensure_scalar_type(sem, bucle::sem::TypeKind::Error);

  const std::string& name = spec->get_tname();
  if (name == "integer") return ensure_scalar_type(sem, bucle::sem::TypeKind::Integer);
  if (name == "real") return ensure_scalar_type(sem, bucle::sem::TypeKind::Real);
  if (name == "boolean") return ensure_scalar_type(sem, bucle::sem::TypeKind::Boolean);
  if (name == "string") return ensure_scalar_type(sem, bucle::sem::TypeKind::String);
  return ensure_scalar_type(sem, bucle::sem::TypeKind::Error);
}

static const bucle::sem::Type* node_type(const bucle::sem::Context& sem,
                                         const bucle::ast::BaseASTNode* node) {
  if (!node) return nullptr;
  auto it = sem.resolvedType.find(node);
  if (it != sem.resolvedType.end()) return it->second;
  return nullptr;
}

static void set_symbol_type_for_identifiers(bucle::sem::Context& sem,
                                            const bucle::ast::BaseASTNode* head,
                                            const bucle::sem::Type* type) {
  for_each_sequence_item(head, [&](const bucle::ast::BaseASTNode& node) {
    const auto* ident = dynamic_cast<const IdentifierASTNode*>(&node);
    if (!ident) return;

    auto it = sem.resolvedSymbol.find(ident);
    if (it == sem.resolvedSymbol.end() || !it->second) return;
    const_cast<bucle::sem::Symbol*>(it->second)->declaredType = type;
    sem.resolvedType[ident] = type;
  });
}

static std::vector<const bucle::sem::Type*> collect_parameter_types(const bucle::sem::Context& sem,
                                                                    const bucle::ast::BaseASTNode* params_node) {
  std::vector<const bucle::sem::Type*> params;
  const auto* block = dynamic_cast<const ParamDeclarationBlockASTNode*>(params_node);
  if (!block) return params;

  for_each_sequence_item(block->get_PARAMETERS(), [&](const bucle::ast::BaseASTNode& node) {
    const auto* item = dynamic_cast<const ParamDeclarationItemASTNode*>(&node);
    if (!item) return;

    const bucle::sem::Type* type = node_type(sem, item->get_TYPE());
    if (!type) return;

    for_each_sequence_item(item->get_IDENTIFIERS(), [&](const bucle::ast::BaseASTNode& ident_node) {
      const auto* ident = dynamic_cast<const IdentifierASTNode*>(&ident_node);
      if (!ident) return;
      auto it = sem.resolvedSymbol.find(ident);
      if (it == sem.resolvedSymbol.end() || !it->second) return;
      params.push_back(type);
    });
  });

  return params;
}

static const bucle::sem::Type* routine_return_type(const bucle::sem::Type* type) {
  if (!type) return nullptr;
  if (type->kind == bucle::sem::TypeKind::Function && !type->params.empty()) {
    return type->params.front();
  }
  if (type->kind == bucle::sem::TypeKind::Procedure) {
    return nullptr;
  }
  return type;
}

static bool is_integer_type(const bucle::sem::Type* type) {
  return type && type->kind == bucle::sem::TypeKind::Integer;
}

static bool is_real_type(const bucle::sem::Type* type) {
  return type && type->kind == bucle::sem::TypeKind::Real;
}

static bool is_boolean_type(const bucle::sem::Type* type) {
  return type && type->kind == bucle::sem::TypeKind::Boolean;
}

static bool is_string_type(const bucle::sem::Type* type) {
  return type && type->kind == bucle::sem::TypeKind::String;
}

static bool is_numeric_type(const bucle::sem::Type* type) {
  return is_integer_type(type) || is_real_type(type);
}

static bool looks_integral_number(double value) {
  return std::floor(value) == value;
}

class PascalliBuildScopesAST final : public bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliBuildScopesAST"; }

  bool run(bucle::ast::BaseASTNode& root, bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;

    bucle::sem::Context& sem = *ctx.sem;
    sem.scopes.clear();
    sem.owningScope.clear();
    sem.globalScope = sem.createScope(bucle::sem::ScopeKind::Global, nullptr, &root);

    struct Visitor final : bucle::ast::BaseASTNode::IVisitor {
      bucle::sem::Context& sem;
      std::vector<const bucle::sem::Scope*> stack;

      explicit Visitor(bucle::sem::Context& in_sem) : sem(in_sem) {}

      bucle::ast::BaseASTNode::VisitCtl::Action pre(const bucle::ast::BaseASTNode& node,
                                                    int depth) override {
        (void)depth;
        const bucle::sem::Scope* parent = stack.empty() ? sem.globalScope : stack.back();
        const bucle::sem::Scope* current = parent;

        if (&node == sem.globalScope->owner) {
          current = sem.globalScope;
        } else if (dynamic_cast<const ProgramDeclarationASTNode*>(&node)) {
          current = sem.globalScope;
        } else if (dynamic_cast<const ProcedureDeclarationASTNode*>(&node) ||
                   dynamic_cast<const FunctionDeclarationASTNode*>(&node)) {
          current = sem.createScope(bucle::sem::ScopeKind::Routine, parent, &node);
        } else if (dynamic_cast<const CompoundStatementASTNode*>(&node)) {
          current = sem.createScope(bucle::sem::ScopeKind::Block, parent, &node);
        }

        sem.owningScope[&node] = current;
        stack.push_back(current);
        return bucle::ast::BaseASTNode::VisitCtl::Continue;
      }

      void post(const bucle::ast::BaseASTNode& node, int depth) override {
        (void)node;
        (void)depth;
        if (!stack.empty()) stack.pop_back();
      }
    } visitor(sem);

    root.traverse(visitor);
    return true;
  }
};

class PascalliCollectDeclsAST final : public bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliCollectDeclsAST"; }

  bool run(bucle::ast::BaseASTNode& root, bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;

    bucle::sem::Context& sem = *ctx.sem;
    sem.symbols.clear();
    sem.resolvedSymbol.clear();

    for (auto& scope : sem.scopes) {
      if (scope) scope->names.clear();
    }

    struct Visitor final : bucle::ast::BaseASTNode::IVisitor {
      bucle::sem::Context& sem;

      explicit Visitor(bucle::sem::Context& in_sem) : sem(in_sem) {}

      bucle::ast::BaseASTNode::VisitCtl::Action pre(const bucle::ast::BaseASTNode& node,
                                                    int depth) override {
        (void)depth;
        collect(node);
        return bucle::ast::BaseASTNode::VisitCtl::Continue;
      }

      void collect(const bucle::ast::BaseASTNode& node) {
        if (const auto* proc = dynamic_cast<const ProcedureDeclarationASTNode*>(&node)) {
          const auto* ident = dynamic_cast<const IdentifierASTNode*>(proc->get_IDENT());
          if (!ident) return;

          const bucle::sem::Scope* decl_scope = declaration_scope_for_routine(sem, node);
          const bucle::sem::Symbol* symbol =
            declare_symbol(sem, decl_scope, bucle::sem::SymbolKind::Procedure,
                           ident->get_identifier(), ident, false);
          record_decl_identifier(sem, *ident, symbol);
          return;
        }

        if (const auto* fn = dynamic_cast<const FunctionDeclarationASTNode*>(&node)) {
          const auto* ident = dynamic_cast<const IdentifierASTNode*>(fn->get_IDENT());
          if (!ident) return;

          const bucle::sem::Scope* decl_scope = declaration_scope_for_routine(sem, node);
          const bucle::sem::Symbol* symbol =
            declare_symbol(sem, decl_scope, bucle::sem::SymbolKind::Function,
                           ident->get_identifier(), ident, false);
          record_decl_identifier(sem, *ident, symbol);
          return;
        }

        if (const auto* params = dynamic_cast<const ParamDeclarationItemASTNode*>(&node)) {
          collect_declared_identifiers(sem,
                                       params->get_IDENTIFIERS(),
                                       scope_for_node(sem, node),
                                       bucle::sem::SymbolKind::Parameter,
                                       true);
          return;
        }

        if (const auto* vars = dynamic_cast<const VarDeclarationItemASTNode*>(&node)) {
          collect_declared_identifiers(sem,
                                       vars->get_IDENTIFIERS(),
                                       scope_for_node(sem, node),
                                       bucle::sem::SymbolKind::Variable,
                                       true);
          return;
        }

        if (const auto* cnst = dynamic_cast<const ConstDeclarationItemASTNode*>(&node)) {
          const auto* ident = dynamic_cast<const IdentifierASTNode*>(cnst->get_IDENT());
          if (!ident) return;

          const bucle::sem::Symbol* symbol =
            declare_symbol(sem,
                           scope_for_node(sem, node),
                           bucle::sem::SymbolKind::Constant,
                           ident->get_identifier(),
                           ident,
                           false);
          record_decl_identifier(sem, *ident, symbol);
          return;
        }

        if (const auto* labels = dynamic_cast<const LabelDeclarationBlockASTNode*>(&node)) {
          collect_declared_identifiers(sem,
                                       labels->get_LABELS(),
                                       scope_for_node(sem, node),
                                       bucle::sem::SymbolKind::Label,
                                       false);
        }
      }
    } visitor(sem);

    root.traverse(visitor);
    return true;
  }
};

class PascalliResolveNamesAST final : public bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliResolveNamesAST"; }

  bool run(bucle::ast::BaseASTNode& root, bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;

    bucle::sem::Context& sem = *ctx.sem;

    struct Visitor final : bucle::ast::BaseASTNode::IVisitor {
      bucle::sem::Context& sem;

      explicit Visitor(bucle::sem::Context& in_sem) : sem(in_sem) {}

      bucle::ast::BaseASTNode::VisitCtl::Action pre(const bucle::ast::BaseASTNode& node,
                                                    int depth) override {
        (void)depth;

        const auto* ident = dynamic_cast<const IdentifierASTNode*>(&node);
        if (!ident) return bucle::ast::BaseASTNode::VisitCtl::Continue;
        if (is_declaration_role(ident->get_role())) return bucle::ast::BaseASTNode::VisitCtl::Continue;

        if (sem.resolvedSymbol.find(ident) != sem.resolvedSymbol.end()) {
          return bucle::ast::BaseASTNode::VisitCtl::Continue;
        }

        const bucle::sem::Symbol* symbol =
          lookup_symbol(scope_for_node(sem, node), ident->get_identifier());
        if (symbol) {
          sem.resolvedSymbol[ident] = symbol;
        }

        return bucle::ast::BaseASTNode::VisitCtl::Continue;
      }
    } visitor(sem);

    root.traverse(visitor);
    return true;
  }
};

class PascalliResolveTypesAST final : public bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliResolveTypesAST"; }

  bool run(bucle::ast::BaseASTNode& root, bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;

    bucle::sem::Context& sem = *ctx.sem;
    sem.types.clear();
    sem.resolvedType.clear();
    sem.valueCategory.clear();
    sem.constValue.clear();

    const bucle::sem::Type* errorType = ensure_scalar_type(sem, bucle::sem::TypeKind::Error);
    const bucle::sem::Type* voidType = ensure_scalar_type(sem, bucle::sem::TypeKind::Void);
    const bucle::sem::Type* integerType = ensure_scalar_type(sem, bucle::sem::TypeKind::Integer);
    const bucle::sem::Type* realType = ensure_scalar_type(sem, bucle::sem::TypeKind::Real);
    const bucle::sem::Type* booleanType = ensure_scalar_type(sem, bucle::sem::TypeKind::Boolean);
    const bucle::sem::Type* stringType = ensure_scalar_type(sem, bucle::sem::TypeKind::String);

    for (const auto& symbol : sem.symbols) {
      if (symbol) symbol->declaredType = nullptr;
    }

    auto order = [&]() {
      struct Collector final : bucle::ast::BaseASTNode::IVisitor {
        std::vector<const bucle::ast::BaseASTNode*> out;
        void post(const bucle::ast::BaseASTNode& node, int depth) override {
          (void)depth;
          out.push_back(&node);
        }
      } collector;

      root.traverse(collector);
      return collector.out;
    }();

    for (const bucle::ast::BaseASTNode* node : order) {
      if (const auto* spec = dynamic_cast<const TypeSpecificationItemASTNode*>(node)) {
        sem.resolvedType[node] = declared_type_from_spec(sem, spec);
        sem.valueCategory[node] = bucle::sem::ValueCategory::RValue;
        continue;
      }

      if (const auto* num = dynamic_cast<const NumberASTNode*>(node)) {
        const bool isIntegral = looks_integral_number(num->get_value());
        sem.resolvedType[node] = isIntegral ? integerType : realType;
        sem.valueCategory[node] = bucle::sem::ValueCategory::RValue;

        bucle::sem::ConstValue value;
        if (isIntegral) {
          value.kind = bucle::sem::ConstValue::Kind::Int;
          value.intValue = static_cast<long long>(num->get_value());
        } else {
          value.kind = bucle::sem::ConstValue::Kind::Real;
          value.realValue = num->get_value();
        }
        sem.constValue[node] = value;
        continue;
      }

      if (const auto* str = dynamic_cast<const StringASTNode*>(node)) {
        sem.resolvedType[node] = stringType;
        sem.valueCategory[node] = bucle::sem::ValueCategory::RValue;

        bucle::sem::ConstValue value;
        value.kind = bucle::sem::ConstValue::Kind::String;
        value.stringValue = str->get_text();
        sem.constValue[node] = std::move(value);
        continue;
      }

      if (const auto* boolean = dynamic_cast<const BooleanASTNode*>(node)) {
        sem.resolvedType[node] = booleanType;
        sem.valueCategory[node] = bucle::sem::ValueCategory::RValue;

        bucle::sem::ConstValue value;
        value.kind = bucle::sem::ConstValue::Kind::Bool;
        value.boolValue = boolean->get_value();
        sem.constValue[node] = value;
        continue;
      }

      if (const auto* ident = dynamic_cast<const IdentifierASTNode*>(node)) {
        auto it = sem.resolvedSymbol.find(ident);
        if (it != sem.resolvedSymbol.end() && it->second) {
          const bucle::sem::Symbol* symbol = it->second;
          sem.resolvedType[node] = symbol->declaredType ? symbol->declaredType : errorType;

          bool mutable_lvalue =
            symbol->isMutable &&
            symbol->kind != bucle::sem::SymbolKind::Builtin &&
            symbol->kind != bucle::sem::SymbolKind::Procedure &&
            symbol->kind != bucle::sem::SymbolKind::Function;
          sem.valueCategory[node] =
            mutable_lvalue ? bucle::sem::ValueCategory::LValue : bucle::sem::ValueCategory::RValue;
        } else {
          sem.resolvedType[node] = errorType;
          sem.valueCategory[node] = bucle::sem::ValueCategory::Invalid;
        }
        continue;
      }

      if (const auto* params = dynamic_cast<const ParamDeclarationItemASTNode*>(node)) {
        const bucle::sem::Type* type = node_type(sem, params->get_TYPE());
        if (!type) type = errorType;
        sem.resolvedType[node] = type;
        sem.valueCategory[node] = bucle::sem::ValueCategory::RValue;
        set_symbol_type_for_identifiers(sem, params->get_IDENTIFIERS(), type);
        continue;
      }

      if (const auto* vars = dynamic_cast<const VarDeclarationItemASTNode*>(node)) {
        const bucle::sem::Type* type = node_type(sem, vars->get_TYPE());
        if (!type) type = errorType;
        sem.resolvedType[node] = type;
        sem.valueCategory[node] = bucle::sem::ValueCategory::RValue;
        set_symbol_type_for_identifiers(sem, vars->get_IDENTIFIERS(), type);
        continue;
      }

      if (const auto* cnst = dynamic_cast<const ConstDeclarationItemASTNode*>(node)) {
        const bucle::sem::Type* type = node_type(sem, cnst->get_VALUE());
        if (!type) type = errorType;
        sem.resolvedType[node] = type;
        sem.valueCategory[node] = bucle::sem::ValueCategory::RValue;

        const auto* ident = dynamic_cast<const IdentifierASTNode*>(cnst->get_IDENT());
        if (!ident) continue;

        auto it = sem.resolvedSymbol.find(ident);
        if (it != sem.resolvedSymbol.end() && it->second) {
          const_cast<bucle::sem::Symbol*>(it->second)->declaredType = type;
        }

        auto valueIt = sem.constValue.find(cnst->get_VALUE());
        if (valueIt != sem.constValue.end()) {
          sem.constValue[ident] = valueIt->second;
        }
        continue;
      }

      if (const auto* proc = dynamic_cast<const ProcedureDeclarationASTNode*>(node)) {
        std::vector<const bucle::sem::Type*> params =
          collect_parameter_types(sem, proc->get_PARAMETERS());
        const bucle::sem::Type* type =
          ensure_routine_type(sem, bucle::sem::TypeKind::Procedure, params);
        sem.resolvedType[node] = type;
        sem.valueCategory[node] = bucle::sem::ValueCategory::RValue;

        const auto* ident = dynamic_cast<const IdentifierASTNode*>(proc->get_IDENT());
        if (!ident) continue;
        auto it = sem.resolvedSymbol.find(ident);
        if (it != sem.resolvedSymbol.end() && it->second) {
          const_cast<bucle::sem::Symbol*>(it->second)->declaredType = type;
          sem.resolvedType[ident] = type;
        }
        continue;
      }

      if (const auto* fn = dynamic_cast<const FunctionDeclarationASTNode*>(node)) {
        const bucle::sem::Type* result = node_type(sem, fn->get_RETURNTYPE());
        if (!result) result = errorType;

        std::vector<const bucle::sem::Type*> params;
        params.push_back(result);
        std::vector<const bucle::sem::Type*> paramTypes =
          collect_parameter_types(sem, fn->get_PARAMETERS());
        params.insert(params.end(), paramTypes.begin(), paramTypes.end());

        const bucle::sem::Type* type =
          ensure_routine_type(sem, bucle::sem::TypeKind::Function, params);
        sem.resolvedType[node] = type;
        sem.valueCategory[node] = bucle::sem::ValueCategory::RValue;

        const auto* ident = dynamic_cast<const IdentifierASTNode*>(fn->get_IDENT());
        if (!ident) continue;
        auto it = sem.resolvedSymbol.find(ident);
        if (it != sem.resolvedSymbol.end() && it->second) {
          const_cast<bucle::sem::Symbol*>(it->second)->declaredType = type;
          sem.resolvedType[ident] = type;
        }
        continue;
      }

      if (const auto* unary = dynamic_cast<const UnaryOperatorASTNode*>(node)) {
        const bucle::sem::Type* operand = node_type(sem, unary->get_OPERAND());
        const std::string op = canonical_operator(unary->get_oper());

        if ((op == "+" || op == "-") && is_numeric_type(operand)) {
          sem.resolvedType[node] = operand;
        } else if (op == "not" && is_boolean_type(operand)) {
          sem.resolvedType[node] = booleanType;
        } else if (op == "not" && is_integer_type(operand)) {
          sem.resolvedType[node] = integerType;
        } else {
          sem.resolvedType[node] = errorType;
        }
        sem.valueCategory[node] = bucle::sem::ValueCategory::RValue;
        continue;
      }

      if (const auto* binary = dynamic_cast<const BinaryOperatorASTNode*>(node)) {
        const bucle::sem::Type* lhs = node_type(sem, binary->get_LHS());
        const bucle::sem::Type* rhs = node_type(sem, binary->get_RHS());
        const std::string op = canonical_operator(binary->get_oper());

        const bool ints = is_integer_type(lhs) && is_integer_type(rhs);
        const bool reals = is_real_type(lhs) && is_real_type(rhs);
        const bool numeric = is_numeric_type(lhs) && is_numeric_type(rhs);
        const bool booleans = is_boolean_type(lhs) && is_boolean_type(rhs);
        const bool strings = is_string_type(lhs) && is_string_type(rhs);

        const bucle::sem::Type* type = errorType;

        if (op == "+" || op == "-" || op == "*") {
          if (ints || reals) type = lhs;
          else if (numeric) type = realType;
        } else if (op == "/") {
          if (numeric) type = realType;
        } else if (op == "div" || op == "mod" || op == "shl" || op == "shr" || op == "<<" || op == ">>") {
          if (ints) type = integerType;
        } else if (op == "and" || op == "or" || op == "xor") {
          if (ints) type = integerType;
          else if (booleans) type = booleanType;
        } else if (op == "=" || op == "<>" || op == "<" || op == "<=" || op == ">" || op == ">=") {
          if ((numeric && (ints || reals || (is_numeric_type(lhs) && is_numeric_type(rhs)))) ||
              (booleans && (op == "=" || op == "<>")) ||
              (strings && (op == "=" || op == "<>"))) {
            type = booleanType;
          }
        }

        sem.resolvedType[node] = type;
        sem.valueCategory[node] = bucle::sem::ValueCategory::RValue;
        continue;
      }

      if (const auto* call = dynamic_cast<const FunctionCallASTNode*>(node)) {
        const bucle::sem::Type* type = errorType;
        if (const auto* callee = dynamic_cast<const IdentifierASTNode*>(call->get_CALLEE())) {
          auto it = sem.resolvedSymbol.find(callee);
          if (it != sem.resolvedSymbol.end() && it->second) {
            type = routine_return_type(it->second->declaredType);
            if (!type) type = errorType;
          }
        }
        sem.resolvedType[node] = type;
        sem.valueCategory[node] = bucle::sem::ValueCategory::RValue;
        continue;
      }

      if (const auto* call = dynamic_cast<const ProcedureCallStatementASTNode*>(node)) {
        (void)call;
        sem.resolvedType[node] = voidType;
        sem.valueCategory[node] = bucle::sem::ValueCategory::RValue;
        continue;
      }
    }

    return true;
  }
};

class PascalliResolveBuiltinsAST final : public bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliResolveBuiltinsAST"; }

  bool run(bucle::ast::BaseASTNode& root, bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;

    bucle::sem::Context& sem = *ctx.sem;
    sem.resolvedCall.clear();

    struct Visitor final : bucle::ast::BaseASTNode::IVisitor {
      bucle::sem::Context& sem;

      explicit Visitor(bucle::sem::Context& in_sem) : sem(in_sem) {}

      bucle::ast::BaseASTNode::VisitCtl::Action pre(const bucle::ast::BaseASTNode& node,
                                                    int depth) override {
        (void)depth;
        resolve_builtin(node);
        return bucle::ast::BaseASTNode::VisitCtl::Continue;
      }

      void resolve_builtin(const bucle::ast::BaseASTNode& node) {
        const IdentifierASTNode* ident = nullptr;

        if (const auto* proc = dynamic_cast<const ProcedureCallStatementASTNode*>(&node)) {
          ident = dynamic_cast<const IdentifierASTNode*>(proc->get_CALLEE());
        } else if (const auto* fn = dynamic_cast<const FunctionCallASTNode*>(&node)) {
          ident = dynamic_cast<const IdentifierASTNode*>(fn->get_CALLEE());
        } else {
          return;
        }

        if (!ident) return;
        bucle::sem::BuiltinKind builtin = builtin_from_name(ident->get_identifier());
        if (builtin == bucle::sem::BuiltinKind::None) return;

        auto resolved = sem.resolvedSymbol.find(ident);
        if (resolved != sem.resolvedSymbol.end() &&
            resolved->second &&
            resolved->second->kind != bucle::sem::SymbolKind::Builtin) {
          return;
        }

        bucle::sem::CallBinding binding;
        binding.builtin = builtin;
        binding.calleeSymbol = ensure_builtin_symbol(sem, ident->get_identifier());
        sem.resolvedSymbol[ident] = binding.calleeSymbol;
        sem.resolvedCall[&node] = binding;
      }
    } visitor(sem);

    root.traverse(visitor);
    return true;
  }
};

} // namespace

void register_pascalli_semantic_passes() {
  bucle::passes::registerAstPassFactory(
    "PascalliBuildScopesAST",
    []() { return std::make_unique<PascalliBuildScopesAST>(); });
  bucle::passes::registerAstPassFactory(
    "PascalliCollectDeclsAST",
    []() { return std::make_unique<PascalliCollectDeclsAST>(); });
  bucle::passes::registerAstPassFactory(
    "PascalliResolveNamesAST",
    []() { return std::make_unique<PascalliResolveNamesAST>(); });
  bucle::passes::registerAstPassFactory(
    "PascalliResolveTypesAST",
    []() { return std::make_unique<PascalliResolveTypesAST>(); });
  bucle::passes::registerAstPassFactory(
    "PascalliResolveBuiltinsAST",
    []() { return std::make_unique<PascalliResolveBuiltinsAST>(); });
}

} // namespace bucle::langs::pascalli::sem
