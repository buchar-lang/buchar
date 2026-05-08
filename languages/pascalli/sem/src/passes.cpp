// =============================================
// File: languages\pascalli\sem\src\passes.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/sem/package.hpp>
#include <bucle/langs/pascalli/sem/passes.hpp>

#include <bucle/compiler/sem/passes/ast_pass.hpp>
#include <bucle/compiler/sem/passes/registry.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/names.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>

#include <cmath>
#include <memory>
#include <string>
#include <unordered_set>
#include <vector>

namespace bucle::langs::pascalli::sem {
namespace {

// ---- Shared walking utilities ----

static bool nmatch(const ::bucle::ast::BaseASTNode& n, const char* expected) {
  std::string typeName;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), typeName);
  if (typeName == expected) return true;
  const std::string needle = std::string("::") + expected;
  return typeName.size() >= needle.size() &&
         typeName.compare(typeName.size() - needle.size(),
                          needle.size(), needle) == 0;
}

static const ::bucle::ast::BaseASTNode* cfield(
    const ::bucle::ast::BaseASTNode& n, const char* f) {
  const ::bucle::ast::BaseASTNode* child = nullptr;
  n.getField(f, child);
  return child;
}

static const ::bucle::sem::Scope* own_scope(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* n) {
  if (!n) return nullptr;
  auto it = sem.owningScope.find(n);
  return it != sem.owningScope.end() ? it->second : nullptr;
}

static std::vector<const ::bucle::ast::BaseASTNode*>
seq_items(const ::bucle::ast::BaseASTNode* head) {
  std::vector<const ::bucle::ast::BaseASTNode*> items;
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  const ::bucle::ast::BaseASTNode* cur = head;
  while (cur && seen.insert(cur).second) {
    const ::bucle::ast::BaseASTNode* item = nullptr;
    const ::bucle::ast::BaseASTNode* next = nullptr;
    (void)cur->getField("ITEM", item);
    (void)cur->getField("NEXT", next);
    if (item) items.push_back(item);
    cur = next;
  }
  return items;
}

static bool extract_ident(const ::bucle::ast::BaseASTNode& n, std::string& out) {
  if (n.getField("identifier", out)) return true;
  if (n.getField("tname", out)) return true;
  if (n.getField("text", out)) return true;
  return false;
}

static bool extract_str(
    const ::bucle::ast::BaseASTNode& n, const char* f, std::string& out) {
  if (n.getFieldStr(f, out)) return true;
  const auto* child = cfield(n, f);
  if (!child) return false;
  return extract_ident(*child, out);
}

static bool ident_role_eq(
    const ::bucle::ast::BaseASTNode& n, const char* role) {
  std::string r;
  n.getField("role", r);
  return r == role;
}

static void collect_children(
    const ::bucle::ast::BaseASTNode& n,
    std::vector<const ::bucle::ast::BaseASTNode*>& out) {
  for (const auto& fd : n.getFieldDescriptors()) {
    ::bucle::ast::FieldRole role = fd.role;
    if (role == ::bucle::ast::FieldRole::Auto && fd.getterAny)
      role = ::bucle::ast::FieldRole::Child;
    if (role != ::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
    void* raw = nullptr;
    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(&n), raw) || !raw)
      continue;
    out.push_back(static_cast<const ::bucle::ast::BaseASTNode*>(raw));
  }
}

static const ::bucle::sem::Type* resolved_type(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* n) {
  if (!n) return nullptr;
  auto it = sem.resolvedType.find(n);
  return it != sem.resolvedType.end() ? it->second : nullptr;
}

static bool pascalli_build_scopes_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  (void)pkg; (void)encl;
  // rule: program_global_scope
  if (nmatch(node, "ProgramDeclarationASTNode")) {
      sem.createScope(::bucle::sem::ScopeKind::Global, nullptr, &node);
      {
        const ::bucle::sem::Scope* _sc =
          ::bucle::sem::helpers::scopeByOwner(sem, &node);
        if (_sc) ::bucle::sem::helpers::setOwningScope(sem, &node, &node);
      }
      return true;
  }
  // rule: procedure_routine_scope
  if (nmatch(node, "ProcedureDeclarationASTNode")) {
      sem.createScope(::bucle::sem::ScopeKind::Routine, encl, &node);
      {
        const ::bucle::sem::Scope* _sc =
          ::bucle::sem::helpers::scopeByOwner(sem, &node);
        if (_sc) ::bucle::sem::helpers::setOwningScope(sem, &node, &node);
      }
      return true;
  }
  // rule: function_routine_scope
  if (nmatch(node, "FunctionDeclarationASTNode")) {
      sem.createScope(::bucle::sem::ScopeKind::Routine, encl, &node);
      {
        const ::bucle::sem::Scope* _sc =
          ::bucle::sem::helpers::scopeByOwner(sem, &node);
        if (_sc) ::bucle::sem::helpers::setOwningScope(sem, &node, &node);
      }
      return true;
  }
  // rule: compound_block_scope
  if (nmatch(node, "CompoundStatementASTNode")) {
      sem.createScope(::bucle::sem::ScopeKind::Block, encl, &node);
      {
        const ::bucle::sem::Scope* _sc =
          ::bucle::sem::helpers::scopeByOwner(sem, &node);
        if (_sc) ::bucle::sem::helpers::setOwningScope(sem, &node, &node);
      }
      return true;
  }
  return true;
}

static bool pascalli_build_scopes_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!pascalli_build_scopes_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !pascalli_build_scopes_walk(*c, sem, childScope)) return false;
  return true;
}

static bool pascalli_collect_decls_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  (void)pkg; (void)encl;
  // rule: declare_procedure_symbol
  if (nmatch(node, "ProcedureDeclarationASTNode")) {
      {
        const auto* _decl = cfield(node, "IDENT");
        std::string _name;
        if (_decl) extract_ident(*_decl, _name);
        const auto* _scope = encl;
        if (!_name.empty() && _scope) {
          const auto* _sym = ::bucle::sem::helpers::declareSymbol(
            sem, _scope, ::bucle::sem::SymbolKind::Procedure, _name, _decl, false, pkg);
          if (_decl && _sym) sem.resolvedSymbol[_decl] = _sym;
        }
      }
      return true;
  }
  // rule: declare_function_symbol
  if (nmatch(node, "FunctionDeclarationASTNode")) {
      {
        const auto* _decl = cfield(node, "IDENT");
        std::string _name;
        if (_decl) extract_ident(*_decl, _name);
        const auto* _scope = encl;
        if (!_name.empty() && _scope) {
          const auto* _sym = ::bucle::sem::helpers::declareSymbol(
            sem, _scope, ::bucle::sem::SymbolKind::Function, _name, _decl, false, pkg);
          if (_decl && _sym) sem.resolvedSymbol[_decl] = _sym;
        }
      }
      return true;
  }
  // rule: declare_parameters
  if (nmatch(node, "ParamDeclarationItemASTNode")) {
      {
        const auto* _idents = cfield(node, "IDENTIFIERS");
        const auto* _scope = own_scope(sem, &node);
        if (_idents && _scope) {
          for (const auto* _item : seq_items(_idents)) {
            std::string _name;
            if (!extract_ident(*_item, _name)) continue;
            const auto* _sym = ::bucle::sem::helpers::declareSymbol(
              sem, _scope, ::bucle::sem::SymbolKind::Parameter, _name, _item, true, pkg);
            if (_sym) sem.resolvedSymbol[_item] = _sym;
          }
        }
      }
      return true;
  }
  // rule: declare_variables
  if (nmatch(node, "VarDeclarationItemASTNode")) {
      {
        const auto* _idents = cfield(node, "IDENTIFIERS");
        const auto* _scope = own_scope(sem, &node);
        if (_idents && _scope) {
          for (const auto* _item : seq_items(_idents)) {
            std::string _name;
            if (!extract_ident(*_item, _name)) continue;
            const auto* _sym = ::bucle::sem::helpers::declareSymbol(
              sem, _scope, ::bucle::sem::SymbolKind::Variable, _name, _item, true, pkg);
            if (_sym) sem.resolvedSymbol[_item] = _sym;
          }
        }
      }
      return true;
  }
  // rule: declare_const_symbol
  if (nmatch(node, "ConstDeclarationItemASTNode")) {
      {
        const auto* _decl = cfield(node, "IDENT");
        std::string _name;
        if (_decl) extract_ident(*_decl, _name);
        const auto* _scope = own_scope(sem, &node);
        if (!_name.empty() && _scope) {
          const auto* _sym = ::bucle::sem::helpers::declareSymbol(
            sem, _scope, ::bucle::sem::SymbolKind::Constant, _name, _decl, false, pkg);
          if (_decl && _sym) sem.resolvedSymbol[_decl] = _sym;
        }
      }
      return true;
  }
  // rule: declare_labels
  if (nmatch(node, "LabelDeclarationBlockASTNode")) {
      {
        const auto* _idents = cfield(node, "LABELS");
        const auto* _scope = own_scope(sem, &node);
        if (_idents && _scope) {
          for (const auto* _item : seq_items(_idents)) {
            std::string _name;
            if (!extract_ident(*_item, _name)) continue;
            const auto* _sym = ::bucle::sem::helpers::declareSymbol(
              sem, _scope, ::bucle::sem::SymbolKind::Label, _name, _item, false, pkg);
            if (_sym) sem.resolvedSymbol[_item] = _sym;
          }
        }
      }
      return true;
  }
  return true;
}

static bool pascalli_collect_decls_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!pascalli_collect_decls_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !pascalli_collect_decls_walk(*c, sem, childScope)) return false;
  return true;
}

static bool pascalli_resolve_names_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  (void)pkg; (void)encl;
  // rule: bind_identifier_uses
  if (nmatch(node, "IdentifierASTNode") && !(ident_role_eq(node, "program_name")) && !(ident_role_eq(node, "procedure_name")) && !(ident_role_eq(node, "function_name")) && !(ident_role_eq(node, "variable_declaration")) && !(ident_role_eq(node, "parameter")) && !(ident_role_eq(node, "const_declaration")) && !(ident_role_eq(node, "label_declaration")) && !(sem.resolvedSymbol.count(&node) > 0)) {
      {
        std::string _name;
        if (extract_ident(node, _name)) {
          const auto* _scope = own_scope(sem, &node);
          ::bucle::sem::helpers::bindIdentifier(sem, &node, _name, _scope, pkg);
        }
      }
  }
  return true;
}

static bool pascalli_resolve_names_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!pascalli_resolve_names_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !pascalli_resolve_names_walk(*c, sem, childScope)) return false;
  return true;
}

static bool pascalli_resolve_builtins_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  (void)pkg; (void)encl;
  // rule: bind_builtin_procedure_call
  if (nmatch(node, "ProcedureCallStatementASTNode")) {
      {
        const auto* _callee = cfield(node, "CALLEE");
        if (_callee) {
          std::string _cn;
          extract_ident(*_callee, _cn);
          ::bucle::sem::helpers::bindBuiltinCall(sem, &node, _callee, _cn, true, pkg);
        }
      }
  }
  // rule: bind_builtin_function_call
  if (nmatch(node, "FunctionCallASTNode")) {
      {
        const auto* _callee = cfield(node, "CALLEE");
        if (_callee) {
          std::string _cn;
          extract_ident(*_callee, _cn);
          ::bucle::sem::helpers::bindBuiltinCall(sem, &node, _callee, _cn, true, pkg);
        }
      }
  }
  // rule: bind_builtin_value_identifiers
  if (nmatch(node, "IdentifierASTNode")) {
      {
        std::string _ident;
        extract_ident(node, _ident);
        if (!_ident.empty()) {
          if (_ident == "inputln") {
            ::bucle::sem::CallBinding _cb;
            _cb.builtin = ::bucle::sem::BuiltinKind::InputLn;
            sem.resolvedCall[&node] = _cb;
          }
        }
      }
  }
  return true;
}

static bool pascalli_resolve_builtins_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!pascalli_resolve_builtins_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !pascalli_resolve_builtins_walk(*c, sem, childScope)) return false;
  return true;
}

static bool pascalli_resolve_types_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  (void)pkg; (void)encl;
  // rule: type_specification_item
  if (nmatch(node, "TypeSpecificationItemASTNode")) {
      {
        std::string _tn;
        if (!extract_str(node, "tname", _tn)) {
          ::bucle::sem::helpers::setBuiltinType(sem, &node, "error");
        } else {
          const std::string _key =
            ::bucle::sem::canonicalize_name(_tn, pkg.namePolicy.caseSensitive);
          ::bucle::sem::helpers::setBuiltinType(sem, &node, _key);
        }
      }
      ::bucle::sem::helpers::setValueCategory(sem, &node, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: array_type_specification
  if (nmatch(node, "ArrayTypeSpecificationASTNode")) {
      {
        const auto* _err = ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
        double _lowD = 0.0, _highD = 0.0;
        const ::bucle::ast::BaseASTNode* _lowN = nullptr;
        node.getField("LOW", _lowN);
        if (_lowN) _lowN->getField("value", _lowD);
        const ::bucle::ast::BaseASTNode* _highN = nullptr;
        node.getField("HIGH", _highN);
        if (_highN) _highN->getField("value", _highD);
        const ::bucle::ast::BaseASTNode* _elemN = nullptr;
        node.getField("ELEMENT_TYPE", _elemN);
        const ::bucle::sem::Type* _elemTy = _err;
        if (_elemN) {
          auto _eit = sem.resolvedType.find(_elemN);
          if (_eit != sem.resolvedType.end() && _eit->second) _elemTy = _eit->second;
        }
        sem.resolvedType[&node] = ::bucle::sem::helpers::createArrayType(
          sem, _elemTy, static_cast<long long>(_lowD), static_cast<long long>(_highD));
      }
  }
  // rule: number_literal
  if (nmatch(node, "NumberASTNode")) {
      {
        double _d = 0.0;
        if (!node.getField("value", _d)) {
          ::bucle::sem::helpers::setBuiltinType(sem, &node, "error");
        } else {
          const bool _ii = (std::floor(_d) == _d);
          ::bucle::sem::ConstValue _cv;
          if (_ii) {
            ::bucle::sem::helpers::setBuiltinType(sem, &node, "integer");
            _cv.kind = ::bucle::sem::ConstValue::Kind::Int;
            _cv.intValue = static_cast<long long>(_d);
          } else {
            ::bucle::sem::helpers::setBuiltinType(sem, &node, "real");
            _cv.kind = ::bucle::sem::ConstValue::Kind::Real;
            _cv.realValue = _d;
          }
          ::bucle::sem::helpers::setConstValue(sem, &node, std::move(_cv));
        }
      }
      ::bucle::sem::helpers::setValueCategory(sem, &node, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: string_literal
  if (nmatch(node, "StringASTNode")) {
      ::bucle::sem::helpers::setBuiltinType(sem, &node, "string");
      ::bucle::sem::helpers::setValueCategory(sem, &node, ::bucle::sem::ValueCategory::RValue);
      {
        ::bucle::sem::ConstValue _cv;
        std::string _txt;
        if (node.getField("text", _txt)) {
          _cv.kind = ::bucle::sem::ConstValue::Kind::String;
          _cv.stringValue = _txt;
          ::bucle::sem::helpers::setConstValue(sem, &node, std::move(_cv));
        }
      }
  }
  // rule: boolean_literal
  if (nmatch(node, "BooleanASTNode")) {
      ::bucle::sem::helpers::setBuiltinType(sem, &node, "boolean");
      ::bucle::sem::helpers::setValueCategory(sem, &node, ::bucle::sem::ValueCategory::RValue);
      {
        ::bucle::sem::ConstValue _cv;
        std::string _bt;
        if (node.getFieldStr("value", _bt)) {
          const std::string _bk = ::bucle::sem::canonicalize_name(_bt, false);
          _cv.kind = ::bucle::sem::ConstValue::Kind::Bool;
          _cv.boolValue = (_bk == "true" || _bk == "1");
          ::bucle::sem::helpers::setConstValue(sem, &node, std::move(_cv));
        }
      }
  }
  // rule: builtin_identifier_type
  if (nmatch(node, "IdentifierASTNode")) {
      {
        auto _cit = sem.resolvedCall.find(&node);
        if (_cit != sem.resolvedCall.end()) {
          if (_cit->second.builtin == ::bucle::sem::BuiltinKind::InputLn)
            ::bucle::sem::helpers::setBuiltinType(sem, &node, "string");
        }
      }
      ::bucle::sem::helpers::setValueCategory(sem, &node, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: identifier_type_from_symbol
  if (nmatch(node, "IdentifierASTNode") && !(sem.resolvedCall.count(&node) > 0)) {
      {
        const auto* _err = ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
        auto _it = sem.resolvedSymbol.find(&node);
        if (_it != sem.resolvedSymbol.end() && _it->second) {
          const auto* _sym = _it->second;
          const ::bucle::sem::Type* _ty = _sym->declaredType;
          if (_sym->kind == ::bucle::sem::SymbolKind::Function
              && _ty && _ty->kind == ::bucle::sem::TypeKind::Function
              && !_ty->params.empty())
            _ty = _ty->params.front();
          sem.resolvedType[&node] = _ty ? _ty : _err;
          const bool _mlv = _sym->isMutable
            && _sym->kind != ::bucle::sem::SymbolKind::Builtin
            && _sym->kind != ::bucle::sem::SymbolKind::Procedure
            && _sym->kind != ::bucle::sem::SymbolKind::Function;
          ::bucle::sem::helpers::setValueCategory(sem, &node,
            _mlv ? ::bucle::sem::ValueCategory::LValue
                 : ::bucle::sem::ValueCategory::RValue);
        } else {
          sem.resolvedType[&node] = _err;
          ::bucle::sem::helpers::setValueCategory(
            sem, &node, ::bucle::sem::ValueCategory::Invalid);
        }
      }
  }
  // rule: array_access_type
  if (nmatch(node, "ArrayAccessASTNode")) {
      {
        const auto* _err = ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
        const ::bucle::ast::BaseASTNode* _varN = nullptr;
        node.getField("ARRAY_VAR", _varN);
        const ::bucle::sem::Type* _elemTy = _err;
        if (_varN) {
          auto _sit = sem.resolvedSymbol.find(_varN);
          if (_sit != sem.resolvedSymbol.end() && _sit->second) {
            const auto* _elem = ::bucle::sem::helpers::getArrayElementType(
              _sit->second->declaredType);
            if (_elem) _elemTy = _elem;
          }
        }
        sem.resolvedType[&node] = _elemTy;
        std::string _role;
        node.getFieldStr("role", _role);
        ::bucle::sem::helpers::setValueCategory(sem, &node,
          (_role == "array_assignment_lhs")
            ? ::bucle::sem::ValueCategory::LValue
            : ::bucle::sem::ValueCategory::RValue);
      }
  }
  // rule: parameter_decl_type
  if (nmatch(node, "ParamDeclarationItemASTNode")) {
      {
        const auto* _tc = cfield(node, "TYPE");
        const ::bucle::sem::Type* _ty = resolved_type(sem, _tc);
        if (!_ty) _ty = ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
        sem.resolvedType[&node] = _ty;
        const auto* _ids = cfield(node, "IDENTIFIERS");
        for (const auto* _it : seq_items(_ids)) {
          auto _si = sem.resolvedSymbol.find(_it);
          if (_si == sem.resolvedSymbol.end() || !_si->second) continue;
          auto* _sym = const_cast<::bucle::sem::Symbol*>(_si->second);
          _sym->declaredType = _ty;
          sem.resolvedType[_it] = _ty;
        }
      }
      ::bucle::sem::helpers::setValueCategory(sem, &node, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: variable_decl_type
  if (nmatch(node, "VarDeclarationItemASTNode")) {
      {
        const auto* _tc = cfield(node, "TYPE");
        const ::bucle::sem::Type* _ty = resolved_type(sem, _tc);
        if (!_ty) _ty = ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
        sem.resolvedType[&node] = _ty;
        const auto* _ids = cfield(node, "IDENTIFIERS");
        for (const auto* _it : seq_items(_ids)) {
          auto _si = sem.resolvedSymbol.find(_it);
          if (_si == sem.resolvedSymbol.end() || !_si->second) continue;
          auto* _sym = const_cast<::bucle::sem::Symbol*>(_si->second);
          _sym->declaredType = _ty;
          sem.resolvedType[_it] = _ty;
        }
      }
      ::bucle::sem::helpers::setValueCategory(sem, &node, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: const_decl_type_and_value
  if (nmatch(node, "ConstDeclarationItemASTNode")) {
      {
        const auto* _vc = cfield(node, "VALUE");
        const auto* _ic = cfield(node, "IDENT");
        const ::bucle::sem::Type* _ty = resolved_type(sem, _vc);
        if (!_ty) _ty = ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
        sem.resolvedType[&node] = _ty;
        if (_ic) {
          auto _si = sem.resolvedSymbol.find(_ic);
          if (_si != sem.resolvedSymbol.end() && _si->second)
            const_cast<::bucle::sem::Symbol*>(_si->second)->declaredType = _ty;
          if (_vc) {
            auto _ci = sem.constValue.find(_vc);
            if (_ci != sem.constValue.end()) sem.constValue[_ic] = _ci->second;
          }
        }
      }
      ::bucle::sem::helpers::setValueCategory(sem, &node, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: procedure_decl_type
  if (nmatch(node, "ProcedureDeclarationASTNode")) {
      {
        using _TK = ::bucle::sem::TypeKind;
        const _TK _kind = _TK::Procedure;
        std::vector<const ::bucle::sem::Type*> _ps;
        const auto* _pb = cfield(node, "PARAMETERS");
        if (_pb) {
          const auto* _pi = cfield(*_pb, "PARAMETERS");
          for (const auto* _item : seq_items(_pi)) {
            const auto* _it = resolved_type(sem, _item);
            if (!_it) _it = ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
            const auto* _ids = cfield(*_item, "IDENTIFIERS");
            for (const auto* _id : seq_items(_ids)) { (void)_id; _ps.push_back(_it); }
          }
        }
        auto* _rty = ::bucle::sem::helpers::ensureRoutineType(sem, _kind, _ps);
        sem.resolvedType[&node] = _rty;
        const auto* _id = cfield(node, "IDENT");
        if (_id) {
          auto _si = sem.resolvedSymbol.find(_id);
          if (_si != sem.resolvedSymbol.end() && _si->second) {
            auto* _sym = const_cast<::bucle::sem::Symbol*>(_si->second);
            _sym->declaredType = _rty;
            sem.resolvedType[_id] = _rty;
          }
        }
      }
      ::bucle::sem::helpers::setValueCategory(sem, &node, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: function_decl_type
  if (nmatch(node, "FunctionDeclarationASTNode")) {
      {
        using _TK = ::bucle::sem::TypeKind;
        const _TK _kind = _TK::Function;
        std::vector<const ::bucle::sem::Type*> _ps;
        const auto* _rc = cfield(node, "RETURNTYPE");
        const auto* _rt = resolved_type(sem, _rc);
        if (!_rt) _rt = ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
        _ps.push_back(_rt);
        const auto* _pb = cfield(node, "PARAMETERS");
        if (_pb) {
          const auto* _pi = cfield(*_pb, "PARAMETERS");
          for (const auto* _item : seq_items(_pi)) {
            const auto* _it = resolved_type(sem, _item);
            if (!_it) _it = ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
            const auto* _ids = cfield(*_item, "IDENTIFIERS");
            for (const auto* _id : seq_items(_ids)) { (void)_id; _ps.push_back(_it); }
          }
        }
        auto* _rty = ::bucle::sem::helpers::ensureRoutineType(sem, _kind, _ps);
        sem.resolvedType[&node] = _rty;
        const auto* _id = cfield(node, "IDENT");
        if (_id) {
          auto _si = sem.resolvedSymbol.find(_id);
          if (_si != sem.resolvedSymbol.end() && _si->second) {
            auto* _sym = const_cast<::bucle::sem::Symbol*>(_si->second);
            _sym->declaredType = _rty;
            sem.resolvedType[_id] = _rty;
          }
        }
      }
      ::bucle::sem::helpers::setValueCategory(sem, &node, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: unary_operator_type
  if (nmatch(node, "UnaryOperatorASTNode")) {
      {
        std::string _op;
        extract_str(node, "oper", _op);
        const auto* _ot = resolved_type(sem, cfield(node, "OPERAND"));
        std::string _err;
        ::bucle::sem::helpers::applyUnaryOperatorTyping(
          sem, &node, _op, _ot, pkg, "unaryOperatorTyping", &_err);
      }
      ::bucle::sem::helpers::setValueCategory(sem, &node, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: binary_operator_type
  if (nmatch(node, "BinaryOperatorASTNode")) {
      {
        std::string _op;
        extract_str(node, "oper", _op);
        const auto* _lt = resolved_type(sem, cfield(node, "LHS"));
        const auto* _rt = resolved_type(sem, cfield(node, "RHS"));
        std::string _err;
        ::bucle::sem::helpers::applyBinaryOperatorTyping(
          sem, &node, _op, _lt, _rt, pkg, "binaryOperatorTyping", &_err);
      }
      ::bucle::sem::helpers::setValueCategory(sem, &node, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: function_call_type
  if (nmatch(node, "FunctionCallASTNode")) {
      {
        const auto* _ty = ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
        const auto* _ce = cfield(node, "CALLEE");
        if (_ce) {
          auto _it = sem.resolvedSymbol.find(_ce);
          if (_it != sem.resolvedSymbol.end() && _it->second) {
            const auto* _dt = _it->second->declaredType;
            if (_dt && _dt->kind == ::bucle::sem::TypeKind::Function
                && !_dt->params.empty())
              _ty = _dt->params.front();
          }
        }
        sem.resolvedType[&node] = _ty;
      }
      ::bucle::sem::helpers::setValueCategory(sem, &node, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: procedure_call_statement_type
  if (nmatch(node, "ProcedureCallStatementASTNode")) {
      ::bucle::sem::helpers::setBuiltinType(sem, &node, "void");
      ::bucle::sem::helpers::setValueCategory(sem, &node, ::bucle::sem::ValueCategory::RValue);
  }
  return true;
}

static bool pascalli_resolve_types_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !pascalli_resolve_types_walk(*c, sem, childScope)) return false;
  if (!pascalli_resolve_types_process(node, sem, encl)) return false;
  return true;
}

class PascalliBuildScopesAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliBuildScopesAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_build_scopes_walk(root, sem, nullptr);
  }
};

class PascalliCollectDeclsAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliCollectDeclsAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_collect_decls_walk(root, sem, nullptr);
  }
};

class PascalliResolveNamesAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliResolveNamesAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_resolve_names_walk(root, sem, nullptr);
  }
};

class PascalliResolveBuiltinsAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliResolveBuiltinsAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_resolve_builtins_walk(root, sem, nullptr);
  }
};

class PascalliResolveTypesAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliResolveTypesAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_resolve_types_walk(root, sem, nullptr);
  }
};

} // namespace

void register_pascalli_semantic_passes() {
  ::bucle::passes::registerAstPassFactory(
    "PascalliBuildScopesAST",
    []() { return std::make_unique<PascalliBuildScopesAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "PascalliCollectDeclsAST",
    []() { return std::make_unique<PascalliCollectDeclsAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "PascalliResolveNamesAST",
    []() { return std::make_unique<PascalliResolveNamesAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "PascalliResolveBuiltinsAST",
    []() { return std::make_unique<PascalliResolveBuiltinsAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "PascalliResolveTypesAST",
    []() { return std::make_unique<PascalliResolveTypesAST>(); });
}

} // namespace bucle::langs::pascalli::sem
