// =============================================
// File: src\sem\printer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/printer.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/sem/builtin.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/scope.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/sem/type.hpp>
#include <bucle/compiler/sem/value.hpp>

#include <algorithm>
#include <ostream>
#include <string>
#include <typeinfo>
#include <unordered_map>
#include <utility>
#include <vector>

namespace bucle::sem {
namespace {

std::string node_name(const ::bucle::ast::BaseASTNode& node) {
  std::string name;
  if (::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), name)) {
    return name;
  }

#if defined(_MSC_VER)
  std::string raw = typeid(node).name();
  const char* prefixes[] = {"class ", "struct "};
  for (const char* prefix : prefixes) {
    if (raw.rfind(prefix, 0) == 0) {
      raw.erase(0, std::char_traits<char>::length(prefix));
      break;
    }
  }
  return raw;
#else
  return typeid(node).name();
#endif
}

const char* scope_kind_name(ScopeKind kind) {
  switch (kind) {
    case ScopeKind::Global: return "Global";
    case ScopeKind::Routine: return "Routine";
    case ScopeKind::Block: return "Block";
    case ScopeKind::Loop: return "Loop";
    case ScopeKind::Conditional: return "Conditional";
    case ScopeKind::Type:   return "Type";
    case ScopeKind::Using:  return "Using";
    case ScopeKind::Rebase: return "Rebase";
    case ScopeKind::Unit:   return "Unit";
  }
  return "Unknown";
}

const char* symbol_kind_name(SymbolKind kind) {
  switch (kind) {
    case SymbolKind::Variable: return "Variable";
    case SymbolKind::Constant: return "Constant";
    case SymbolKind::Parameter: return "Parameter";
    case SymbolKind::Procedure: return "Procedure";
    case SymbolKind::Function: return "Function";
    case SymbolKind::TypeName: return "TypeName";
    case SymbolKind::Label: return "Label";
    case SymbolKind::Builtin: return "Builtin";
  }
  return "Unknown";
}

const char* type_kind_name(TypeKind kind) {
  switch (kind) {
    case TypeKind::Error: return "Error";
    case TypeKind::Void: return "Void";
    case TypeKind::Integer: return "Integer";
    case TypeKind::Real: return "Real";
    case TypeKind::Complex: return "Complex";
    case TypeKind::Boolean: return "Boolean";
    case TypeKind::String: return "String";
    case TypeKind::FixedString: return "FixedString";
    case TypeKind::Array: return "Array";
    case TypeKind::Record:   return "Record";
    case TypeKind::Pointer:  return "Pointer";
    case TypeKind::Enum:     return "Enum";
    case TypeKind::Char:     return "Char";
    case TypeKind::Byte:     return "Byte";
    case TypeKind::Shortint: return "Shortint";
    case TypeKind::Word:     return "Word";
    case TypeKind::Longword: return "Longword";
    case TypeKind::Subrange: return "Subrange";
    case TypeKind::Procedure: return "Procedure";
    case TypeKind::Function: return "Function";
    case TypeKind::UserDefined: return "UserDefined";
    case TypeKind::PhysicalQuantity: return "PhysicalQuantity";
    case TypeKind::SymbolicExpr: return "SymbolicExpr";
    // BUCHAR/1-18A. Added alone, deliberately: this table already omits Tuple,
    // StaticArray, DynArray, View, List, HashSet, Set, SparseArray,
    // SparseMatrix and Reference, all of which read as "Unknown" in a deep sem
    // golden today. Completing it would rewrite goldens for ten kinds this
    // phase does not touch, so Resource joins and the gap is recorded rather
    // than quietly widened.
    case TypeKind::Resource: return "Resource";
    case TypeKind::HashMap: return "HashMap";
    case TypeKind::TaggedUnion: return "TaggedUnion";
    case TypeKind::BigInt: return "BigInt";
  }
  return "Unknown";
}

const char* value_category_name(ValueCategory kind) {
  switch (kind) {
    case ValueCategory::Invalid: return "Invalid";
    case ValueCategory::RValue: return "RValue";
    case ValueCategory::LValue: return "LValue";
  }
  return "Unknown";
}

const char* builtin_kind_name(BuiltinKind kind) {
  switch (kind) {
    case BuiltinKind::None:      return "None";
    case BuiltinKind::Write:     return "Write";
    case BuiltinKind::WriteLn:   return "WriteLn";
    case BuiltinKind::Read:      return "Read";
    case BuiltinKind::ReadLn:    return "ReadLn";
    case BuiltinKind::CastInt:   return "CastInt";
    case BuiltinKind::CastFloat: return "CastFloat";
    default: break;
  }
  return "Unknown";
}

std::string const_value_string(const ConstValue& value) {
  switch (value.kind) {
    case ConstValue::Kind::None:
      return "None";
    case ConstValue::Kind::Int:
      return "Int(" + std::to_string(value.intValue) + ")";
    case ConstValue::Kind::Real:
      return "Real(" + std::to_string(value.realValue) + ")";
    case ConstValue::Kind::Bool:
      return std::string("Bool(") + (value.boolValue ? "true" : "false") + ")";
    case ConstValue::Kind::String:
      return "String(\"" + value.stringValue + "\")";
  }
  return "Unknown";
}

template <class T>
std::unordered_map<const T*, std::size_t> make_index_map(const std::vector<std::unique_ptr<T>>& items) {
  std::unordered_map<const T*, std::size_t> index;
  for (std::size_t i = 0; i < items.size(); ++i) {
    if (items[i]) index.emplace(items[i].get(), i);
  }
  return index;
}

std::unordered_map<const ::bucle::ast::BaseASTNode*, std::size_t>
make_node_index_map(const ::bucle::ast::BaseASTNode& root) {
  struct Collector final : ::bucle::ast::BaseASTNode::IVisitor {
    std::vector<const ::bucle::ast::BaseASTNode*> nodes;

    ::bucle::ast::BaseASTNode::VisitCtl::Action pre(const ::bucle::ast::BaseASTNode& node,
                                                    int depth) override {
      (void)depth;
      nodes.push_back(&node);
      return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
    }
  } collector;

  root.traverse(collector);

  std::unordered_map<const ::bucle::ast::BaseASTNode*, std::size_t> index;
  for (std::size_t i = 0; i < collector.nodes.size(); ++i) {
    index.emplace(collector.nodes[i], i);
  }
  return index;
}

template <class T>
std::string ref_or_dash(const T* ptr,
                        const std::unordered_map<const T*, std::size_t>& index,
                        const char* prefix) {
  if (!ptr) return "-";
  auto it = index.find(ptr);
  if (it == index.end()) return "?";
  return std::string(prefix) + std::to_string(it->second);
}

std::string node_ref_or_dash(const ::bucle::ast::BaseASTNode* node,
                             const std::unordered_map<const ::bucle::ast::BaseASTNode*, std::size_t>& index) {
  if (!node) return "-";
  auto it = index.find(node);
  if (it == index.end()) return "?";
  return "n" + std::to_string(it->second);
}

template <class V>
std::vector<std::pair<std::size_t, V>> sort_node_map(
  const std::unordered_map<const ::bucle::ast::BaseASTNode*, V>& map,
  const std::unordered_map<const ::bucle::ast::BaseASTNode*, std::size_t>& nodeIndex) {
  std::vector<std::pair<std::size_t, V>> rows;
  rows.reserve(map.size());
  for (const auto& it : map) {
    auto nodeIt = nodeIndex.find(it.first);
    if (nodeIt == nodeIndex.end()) continue;
    rows.emplace_back(nodeIt->second, it.second);
  }
  std::sort(rows.begin(), rows.end(), [](const auto& a, const auto& b) {
    return a.first < b.first;
  });
  return rows;
}

template <class K, class V>
std::vector<std::pair<K, V>> sort_by_key(const std::unordered_map<K, V>& map) {
  std::vector<std::pair<K, V>> rows(map.begin(), map.end());
  std::sort(rows.begin(), rows.end(), [](const auto& a, const auto& b) {
    return a.first < b.first;
  });
  return rows;
}

} // namespace

void print(const Context& sem,
           const ::bucle::ast::BaseASTNode& root,
           std::ostream& os) {
  const auto scopeIndex = make_index_map(sem.scopes);
  const auto symbolIndex = make_index_map(sem.symbols);
  const auto typeIndex = make_index_map(sem.types);
  const auto nodeIndex = make_node_index_map(root);
  std::vector<const ::bucle::ast::BaseASTNode*> nodesByIndex(nodeIndex.size(), nullptr);
  for (const auto& it : nodeIndex) {
    if (it.second < nodesByIndex.size()) nodesByIndex[it.second] = it.first;
  }

  os << "language: " << sem.languageKey << '\n';

  os << "types:\n";
  for (std::size_t i = 0; i < sem.types.size(); ++i) {
    const auto& type = sem.types[i];
    if (!type) continue;
    os << "  t" << i
       << ": kind=" << type_kind_name(type->kind)
       << " name=" << type->name;
    if (!type->params.empty()) {
      os << " params=[";
      for (std::size_t j = 0; j < type->params.size(); ++j) {
        if (j) os << ", ";
        os << ref_or_dash(type->params[j], typeIndex, "t");
      }
      os << "]";
    }
    if (type->kind == TypeKind::FixedString)
      os << " capacity=" << type->fixedStringCapacity;
    // BUCHAR/1-13: emitted only for a narrow integer, so that the 64-bit
    // default stays invisible and every existing golden that dumps a type
    // table is unaffected.
    if (::bucle::sem::helpers::isIntegerFamilyKind(type->kind)
        && type->intWidth != 64)
      os << " width=" << type->intWidth;
    os << '\n';
  }

  os << "scopes:\n";
  for (std::size_t i = 0; i < sem.scopes.size(); ++i) {
    const auto& scope = sem.scopes[i];
    if (!scope) continue;
    os << "  s" << i
       << ": kind=" << scope_kind_name(scope->kind)
       << " parent=" << ref_or_dash(scope->parent, scopeIndex, "s")
       << " owner=" << node_ref_or_dash(scope->owner, nodeIndex)
       << '\n';

    const auto names = sort_by_key(scope->names);
    for (const auto& entry : names) {
      os << "    name " << entry.first << " -> "
         << ref_or_dash(entry.second, symbolIndex, "y") << '\n';
    }
  }

  os << "symbols:\n";
  for (std::size_t i = 0; i < sem.symbols.size(); ++i) {
    const auto& symbol = sem.symbols[i];
    if (!symbol) continue;
    os << "  y" << i
       << ": kind=" << symbol_kind_name(symbol->kind)
       << " name=" << symbol->name
       << " scope=" << ref_or_dash(symbol->scope, scopeIndex, "s")
       << " decl=" << node_ref_or_dash(symbol->declNode, nodeIndex)
       << " type=" << ref_or_dash(symbol->declaredType, typeIndex, "t")
       << " mutable=" << (symbol->isMutable ? "true" : "false")
       << " external=" << (symbol->isExternal ? "true" : "false")
       << '\n';
  }

  os << "facts:\n";

  os << "  owningScope:\n";
  for (const auto& row : sort_node_map(sem.owningScope, nodeIndex)) {
    const auto* nodePtr = row.first < nodesByIndex.size() ? nodesByIndex[row.first] : nullptr;
    os << "    n" << row.first;
    if (nodePtr) os << " " << node_name(*nodePtr);
    os << " -> " << ref_or_dash(row.second, scopeIndex, "s") << '\n';
  }

  os << "  resolvedSymbol:\n";
  for (const auto& row : sort_node_map(sem.resolvedSymbol, nodeIndex)) {
    const auto* nodePtr = row.first < nodesByIndex.size() ? nodesByIndex[row.first] : nullptr;
    os << "    n" << row.first;
    if (nodePtr) os << " " << node_name(*nodePtr);
    os << " -> " << ref_or_dash(row.second, symbolIndex, "y") << '\n';
  }

  os << "  resolvedType:\n";
  for (const auto& row : sort_node_map(sem.resolvedType, nodeIndex)) {
    const auto* nodePtr = row.first < nodesByIndex.size() ? nodesByIndex[row.first] : nullptr;
    os << "    n" << row.first;
    if (nodePtr) os << " " << node_name(*nodePtr);
    os << " -> " << ref_or_dash(row.second, typeIndex, "t") << '\n';
  }

  os << "  valueCategory:\n";
  for (const auto& row : sort_node_map(sem.valueCategory, nodeIndex)) {
    const auto* nodePtr = row.first < nodesByIndex.size() ? nodesByIndex[row.first] : nullptr;
    os << "    n" << row.first;
    if (nodePtr) os << " " << node_name(*nodePtr);
    os << " -> " << value_category_name(row.second) << '\n';
  }

  os << "  constValue:\n";
  for (const auto& row : sort_node_map(sem.constValue, nodeIndex)) {
    const auto* nodePtr = row.first < nodesByIndex.size() ? nodesByIndex[row.first] : nullptr;
    os << "    n" << row.first;
    if (nodePtr) os << " " << node_name(*nodePtr);
    os << " -> " << const_value_string(row.second) << '\n';
  }

  os << "  resolvedCall:\n";
  for (const auto& row : sort_node_map(sem.resolvedCall, nodeIndex)) {
    const auto* nodePtr = row.first < nodesByIndex.size() ? nodesByIndex[row.first] : nullptr;
    os << "    n" << row.first;
    if (nodePtr) os << " " << node_name(*nodePtr);
    os << " -> builtin=" << builtin_kind_name(row.second.builtin)
       << " callee=" << ref_or_dash(row.second.calleeSymbol, symbolIndex, "y")
       << " runtimeIntrinsic=" << (row.second.isRuntimeIntrinsic ? "true" : "false");
    os << '\n';
  }

  // BUCLE/VARIANT-1: printed only where a program boxes or projects a tagged
  // union, so the dump of every program that has none is unchanged.
  if (!sem.taggedUnionAlternative.empty()) {
    os << "  taggedUnionAlternative:\n";
    for (const auto& row : sort_node_map(sem.taggedUnionAlternative, nodeIndex)) {
      const auto* nodePtr = row.first < nodesByIndex.size() ? nodesByIndex[row.first] : nullptr;
      os << "    n" << row.first;
      if (nodePtr) os << " " << node_name(*nodePtr);
      os << " -> " << row.second << '\n';
    }
  }
}

} // namespace bucle::sem
