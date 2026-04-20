// =============================================
// File: languages\pascalli\sem\src\passes.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/sem/passes.hpp>

#include <bucle/langs/pascalli/ast/pascalli_declarations.hpp>
#include <bucle/langs/pascalli/ast/pascalli_procedures.hpp>
#include <bucle/langs/pascalli/ast/pascalli_statements.hpp>
#include <bucle/langs/pascalli/ast/pascalli_values.hpp>

#include <bucle/passes/ast_pass.hpp>
#include <bucle/passes/registry.hpp>

#include <bucle/sem/builtin.hpp>
#include <bucle/sem/context.hpp>

#include <memory>
#include <string>
#include <utility>
#include <vector>

namespace bucle::langs::pascalli::sem {
namespace {

using bucle::langs::pascalli::ast::CompoundStatementASTNode;
using bucle::langs::pascalli::ast::FunctionCallASTNode;
using bucle::langs::pascalli::ast::FunctionDeclarationASTNode;
using bucle::langs::pascalli::ast::IdentifierASTNode;
using bucle::langs::pascalli::ast::ProcedureCallStatementASTNode;
using bucle::langs::pascalli::ast::ProcedureDeclarationASTNode;
using bucle::langs::pascalli::ast::ProgramDeclarationASTNode;

static bucle::sem::BuiltinKind builtin_from_name(const std::string& name) {
  if (name == "write") return bucle::sem::BuiltinKind::Write;
  if (name == "writeln") return bucle::sem::BuiltinKind::WriteLn;
  if (name == "read") return bucle::sem::BuiltinKind::Read;
  if (name == "readln") return bucle::sem::BuiltinKind::ReadLn;
  return bucle::sem::BuiltinKind::None;
}

static const bucle::sem::Symbol* ensure_builtin_symbol(bucle::sem::Context& sem,
                                                       const std::string& name) {
  if (!sem.globalScope) {
    sem.createScope(bucle::sem::ScopeKind::Global);
  }

  auto* global = const_cast<bucle::sem::Scope*>(sem.globalScope);
  auto it = global->names.find(name);
  if (it != global->names.end()) return it->second;

  auto* symbol = sem.createSymbol(bucle::sem::SymbolKind::Builtin, name);
  symbol->scope = global;
  global->names.emplace(name, symbol);
  return symbol;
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

        bucle::sem::CallBinding binding;
        binding.builtin = builtin;
        binding.calleeSymbol = ensure_builtin_symbol(sem, ident->get_identifier());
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
    "PascalliResolveBuiltinsAST",
    []() { return std::make_unique<PascalliResolveBuiltinsAST>(); });
}

} // namespace bucle::langs::pascalli::sem
