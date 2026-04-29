// =============================================
// File: languages/pascalli/lowering/src/dynamic_lowerer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

// pascalli_declarations.hpp must precede postorder.hpp (SequenceItemASTNode)
#include <bucle/langs/pascalli/ast/pascalli_declarations.hpp>

#include <bucle/langs/pascalli/lowering/lower_hook_registry.hpp>
#include <bucle/langs/pascalli/lowering/postorder.hpp>
#include <bucle/langs/pascalli/lowering/context.hpp>

#include <bucle/ast/ast_node_factory.hpp>
#include <bucle/bir/module.hpp>
#include <bucle/lower/execution.hpp>
#include <bucle/lower/package.hpp>
#include <bucle/sem/context.hpp>

#include <string>

using namespace bucle::lower;

namespace bucle::langs::pascalli::lowering {
namespace {

static bool node_type_matches(const ::bucle::ast::BaseASTNode& node, const std::string& key) {
  std::string actual;
  if (!::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), actual))
    return false;
  if (actual == key) return true;
  const std::string suffix = "::" + key;
  if (actual.size() > suffix.size())
    return actual.compare(actual.size() - suffix.size(), suffix.size(), suffix) == 0;
  return false;
}

static bool resolve_string_operand(const ::bucle::ast::BaseASTNode& node,
                                   const nlohmann::json& operand,
                                   std::string& out,
                                   std::string& err) {
  if (!operand.is_object()) { err = "operand must be object"; return false; }
  const std::string kind = operand.value("kind", "");
  if (kind == "scalar_field") {
    const std::string field = operand.value("name", "");
    if (!node.getFieldStr(field, out)) { err = "could not read scalar field: " + field; return false; }
    return true;
  }
  if (kind == "literal") {
    if (!operand["value"].is_string()) { err = "literal value must be string"; return false; }
    out = operand["value"].get<std::string>();
    return true;
  }
  err = "unsupported string operand kind: " + kind;
  return false;
}

static bool resolve_bool_operand(const ::bucle::ast::BaseASTNode& node,
                                 const nlohmann::json& operand,
                                 bool& out,
                                 std::string& err) {
  if (!operand.is_object()) { err = "operand must be object"; return false; }
  const std::string kind = operand.value("kind", "");
  if (kind == "scalar_field") {
    const std::string field = operand.value("name", "");
    std::string text;
    if (!node.getFieldStr(field, text)) { err = "could not read scalar field: " + field; return false; }
    out = (text == "true" || text == "1");
    return true;
  }
  if (kind == "literal") {
    if (!operand["value"].is_boolean()) { err = "literal value must be bool"; return false; }
    out = operand["value"].get<bool>();
    return true;
  }
  err = "unsupported bool operand kind: " + kind;
  return false;
}

static bool blockHasTerminator(const ::bucle::bir::BasicBlock* BB) {
  if (!BB || BB->insts.empty()) return false;
  const auto op = BB->insts.back().op;
  using Op = ::bucle::bir::Op;
  return op == Op::Ret || op == Op::Br || op == Op::CondBr;
}

class PascalliDynamicLowerer {
public:
  PascalliDynamicLowerer(Context& C, const LoweringPackage& pkg) : C_(C), pkg_(pkg) {
    C_.lowerExprCallback = [this](const ::bucle::ast::BaseASTNode* n) { lowerExprTree(n); };
    C_.lowerStmtCallback = [this](const ::bucle::ast::BaseASTNode* n) { lowerStatement(n); };
  }

  ~PascalliDynamicLowerer() {
    C_.lowerExprCallback = nullptr;
    C_.lowerStmtCallback = nullptr;
  }

  bool lower(const ::bucle::ast::BaseASTNode& root, std::string& err) {
    err_.clear();
    lowerStatement(&root);
    if (!err_.empty()) { err = err_; return false; }
    return true;
  }

private:
  void lowerExprTree(const ::bucle::ast::BaseASTNode* root) {
    if (!root) return;
    auto nodes = collectPostOrder(*root);
    for (const auto* n : nodes) {
      dispatchExpr(*n);
      if (!err_.empty()) return;
    }
  }

  void lowerStatement(const ::bucle::ast::BaseASTNode* stmt) {
    if (!stmt) return;
    if (blockHasTerminator(C_.B.BB)) {
      // LabelEntryPointASTNode bypasses the terminator guard
      if (!node_type_matches(*stmt, "LabelEntryPointASTNode")) return;
    }
    dispatchStmt(*stmt);
  }

  void dispatchExpr(const ::bucle::ast::BaseASTNode& node) {
    const LoweringNodeHook* hook = findHook(node);
    if (!hook || hook->mode != "expr") return;
    execHook(*hook, node);
  }

  void dispatchStmt(const ::bucle::ast::BaseASTNode& node) {
    const LoweringNodeHook* hook = findHook(node);
    if (!hook) return;
    execHook(*hook, node);
  }

  const LoweringNodeHook* findHook(const ::bucle::ast::BaseASTNode& node) const {
    std::string typeName;
    if (!::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), typeName))
      return nullptr;
    // Try full name
    auto it = pkg_.nodeHooks.find(typeName);
    if (it != pkg_.nodeHooks.end()) return &it->second;
    // Try short name (after last "::")
    const auto pos = typeName.rfind("::");
    if (pos != std::string::npos) {
      it = pkg_.nodeHooks.find(typeName.substr(pos + 2));
      if (it != pkg_.nodeHooks.end()) return &it->second;
    }
    return nullptr;
  }

  void execHook(const LoweringNodeHook& hook, const ::bucle::ast::BaseASTNode& node) {
    if (!err_.empty()) return;
    for (const auto& step : hook.steps) {
      if (!execStep(step, node)) return;
    }
    if (!hook.hook.empty()) {
      LoweringHookFn fn = findLoweringHook(hook.hook);
      if (!fn) { err_ = "Unknown lowering hook: " + hook.hook; return; }
      if (!fn(C_, node, err_)) return;
    }
  }

  bool execStep(const LoweringInstruction& step, const ::bucle::ast::BaseASTNode& node) {
    const auto& op   = step.op;
    const auto& args = step.args;

    if (op == "emit_const_cstr") {
      std::string text;
      if (!resolve_string_operand(node, args.value("value", nlohmann::json::object()), text, err_))
        return false;
      C_.val[&node] = C_.B.const_cstr(text);
      return true;
    }
    if (op == "emit_const_i1") {
      bool val = false;
      if (!resolve_bool_operand(node, args.value("value", nlohmann::json::object()), val, err_))
        return false;
      C_.val[&node] = C_.B.const_i1(val);
      return true;
    }
    err_ = "Unimplemented lowering opcode: " + op;
    return false;
  }

  Context& C_;
  const LoweringPackage& pkg_;
  std::string err_;
};

// Entry point registered with runLoweringPipeline
bool pascalli_dynamic_lower(const ::bucle::ast::BaseASTNode& root,
                             const ::bucle::sem::Context& sem,
                             ::bucle::bir::Module& out,
                             const LoweringPackage& package,
                             std::string& err) {
  Context C(out, &sem);
  PascalliDynamicLowerer lowerer(C, package);
  return lowerer.lower(root, err);
}

// Static registration: runs at program startup when this TU is linked.
struct PascalliDynamicLowererRegistrar {
  PascalliDynamicLowererRegistrar() {
    ::bucle::lower::registerDynamicLowerer("pascalli", &pascalli_dynamic_lower);
  }
} g_registrar;

} // namespace
} // namespace bucle::langs::pascalli::lowering
