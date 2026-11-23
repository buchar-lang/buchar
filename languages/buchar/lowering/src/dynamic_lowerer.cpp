// =============================================
// File: languages\buchar\lowering\src\dynamic_lowerer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/lowering/dynamic_lowerer.hpp>

#include <bucle/langs/buchar/lowering/context.hpp>
#include <bucle/langs/buchar/lowering/lower_ops.hpp>

#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/dyn-lower/execution.hpp>
#include <bucle/compiler/dyn-lower/package.hpp>
#include <bucle/compiler/dyn-lower/validator.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/sem/context.hpp>

#include <string>
#include <vector>

namespace bucle::langs::buchar::lowering {

// ─────────────────────────────────────────────────────────────────────────────
// Dynamic dispatcher for BUCHAR Tier C opcodes.
// Wiring (registerDynamicLowerer, registerLanguageOpcodes,
// registerLangOpcodeDispatcher) has moved to lowering_registry.generated.cpp.
// ─────────────────────────────────────────────────────────────────────────────
bool buchar_stmt_dispatcher(
    const std::string&                          opName,
    ::bucle::lower::LoweringContext&            base,
    const ::bucle::ast::BaseASTNode&            node,
    const ::bucle::lower::LoweringInstruction&  step)
{
  auto& C    = static_cast<Context&>(base);
  const auto& args = step.args;

  if (opName == "buchar_lower_program") {
    std::string declsField = args.value("declsField", "DECLS");
    std::vector<std::string> runtimeInitFns;
    if (args.contains("runtimeInitFns") && args["runtimeInitFns"].is_array())
      for (const auto& v : args["runtimeInitFns"])
        if (v.is_string()) runtimeInitFns.push_back(v.get<std::string>());
    ops::impl_buchar_lower_program(C, node, declsField, runtimeInitFns);
    return true;
  }

  if (opName == "buchar_lower_value_decl") {
    ops::impl_buchar_lower_value_decl(C, node,
        args.value("nameField",  "NAME"),
        args.value("typeField",  "TYPE"),
        args.value("valueField", "VALUE"));
    return true;
  }

  if (opName == "buchar_lower_grouped_value_decl") {
    ops::impl_buchar_lower_grouped_value_decl(C, node,
        args.value("namesField",  "NAMES"),
        args.value("typeField",   "TYPE"),
        args.value("valuesField", "VALUES"));
    return true;
  }

  if (opName == "buchar_lower_def_fn") {
    ops::impl_buchar_lower_def_fn(C, node,
        args.value("nameField",       "NAME"),
        args.value("paramsField",     "PARAMS"),
        args.value("returnTypeField", "RETURN_TYPE"),
        args.value("bodyField",       "BODY"));
    return true;
  }

  if (opName == "buchar_lower_return") {
    ops::impl_buchar_lower_return(C, node,
        args.value("valueField", "VALUE"));
    return true;
  }

  if (opName == "buchar_lower_stmt_sequence") {
    ops::impl_buchar_lower_stmt_sequence(C, node,
        args.value("stmtField", "STMT"),
        args.value("nextField", "NEXT"));
    return true;
  }

  if (opName == "buchar_lower_seq_item_decl") {
    ops::impl_buchar_lower_seq_item_decl(C, node,
        args.value("itemField", "ITEM"),
        args.value("nextField", "NEXT"));
    return true;
  }

  if (opName == "buchar_lower_noop") {
    ops::impl_buchar_lower_noop(C, node);
    return true;
  }

  if (opName == "buchar_lower_using") {
    ops::impl_buchar_lower_using(C, node, args.value("bodyField", "BODY"));
    return true;
  }

  if (opName == "buchar_lower_with") {
    ops::impl_buchar_lower_with(C, node,
        args.value("bindingsField", "BINDINGS"),
        args.value("bodyField",     "BODY"));
    return true;
  }

  if (opName == "buchar_lower_while") {
    ops::impl_buchar_lower_while(C, node,
        args.value("conditionField", "COND"),
        args.value("bodyField", "BODY"));
    return true;
  }

  if (opName == "buchar_lower_for_in") {
    ops::impl_buchar_lower_for_in(C, node,
        args.value("varField", "NAME"),
        args.value("rangeField", "RANGE"),
        args.value("bodyField", "BODY"));
    return true;
  }

  if (opName == "buchar_lower_rebase") {
    ops::impl_buchar_lower_rebase(C, node, args.value("bodyField", "BODY"));
    return true;
  }

  if (opName == "buchar_lower_show") {
    ops::impl_buchar_lower_show(C, node, args.value("bodyField", "BODY"));
    return true;
  }

  if (opName == "buchar_lower_tuple_literal") {
    ops::impl_buchar_lower_tuple_literal(C, node,
        args.value("elemsField", "ELEMENTS"));
    return true;
  }

  if (opName == "buchar_lower_list_construct") {
    ops::impl_buchar_lower_list_construct(C, node,
        args.value("argumentsField", "ARGS"));
    return true;
  }

  if (opName == "buchar_lower_sparsematrix_construct") {
    ops::impl_buchar_lower_sparsematrix_construct(C, node,
        args.value("argumentsField", std::string("ARGS")));
    return true;
  }
  if (opName == "buchar_lower_set_construct") {
    ops::impl_buchar_lower_set_construct(C, node,
        args.value("argumentsField", "ARGS"));
    return true;
  }
  if (opName == "buchar_lower_assoc_construct") {
    ops::impl_buchar_lower_assoc_construct(C, node,
        args.value("argumentsField", "ARGS"));
    return true;
  }

  if (opName == "buchar_lower_array_construct") {
    ops::impl_buchar_lower_array_construct(C, node,
        args.value("argumentsField", "ARGS"));
    return true;
  }

  if (opName == "buchar_lower_dynarray_construct") {
    ops::impl_buchar_lower_dynarray_construct(C, node,
        args.value("argumentsField", "ARGS"));
    return true;
  }

  if (opName == "buchar_lower_view_construct") {
    ops::impl_buchar_lower_view_construct(C, node,
        args.value("argumentsField", "ARGS"));
    return true;
  }

  if (opName == "buchar_lower_string_slice") {
    ops::impl_buchar_lower_string_slice(C, node,
        args.value("specsField",  "SPECS"),
        args.value("sourceField", "SOURCE"));
    return true;
  }

  if (opName == "buchar_lower_tuple_unpack") {
    ops::impl_buchar_lower_tuple_unpack(C, node,
        args.value("targetsField", "TARGETS"),
        args.value("valueField",   "VALUE"));
    return true;
  }

  if (opName == "buchar_lower_unary_op") {
    ops::impl_buchar_lower_unary_op(C, node,
        args.value("operField",    "op"),
        args.value("operandField", "OPERAND"));
    return true;
  }

  if (opName == "buchar_lower_aug_assign") {
    // BUCHAR/5-34: a string or linear-algebra target stores through the
    // assignment engine, which needs the same clone table the plain
    // assignment's dispatcher builds.
    const auto& aug_clone_json = args.contains("collectionCloneFns")
                                     ? args["collectionCloneFns"] : nlohmann::json{};
    std::vector<std::pair<std::string, std::string>> augCloneFns;
    if (aug_clone_json.is_object()) {
      for (auto& [k, v] : aug_clone_json.items())
        if (v.is_string()) augCloneFns.emplace_back(k, v.get<std::string>());
    }
    ops::impl_buchar_lower_aug_assign(C, node,
        args.value("opField",        "op"),
        args.value("targetField",    "TARGET"),
        args.value("valueField",     "VALUE"),
        args.value("setFillRangeFn", ""),
        augCloneFns);
    return true;
  }

  if (opName == "buchar_lower_subscript") {
    ops::impl_buchar_lower_subscript(C, node,
        args.value("objectField", "OBJECT"),
        args.value("indexField",  "INDEX"));
    return true;
  }

  if (opName == "buchar_lower_member_expr") {
    // BUCHAR/3-28: the same builtin tables the call op reads, for a qualified
    // call of an imported `expr`.
    const auto& builtinFns_json = args.contains("builtinFns") ? args["builtinFns"] : nlohmann::json{};
    std::vector<std::pair<std::string, std::string>> builtinFns;
    if (builtinFns_json.is_object()) {
      for (auto& [k, v] : builtinFns_json.items())
        if (v.is_string()) builtinFns.emplace_back(k, v.get<std::string>());
    }
    const auto& pureFns_json = args.contains("pureFns") ? args["pureFns"] : nlohmann::json{};
    std::vector<std::string> pureFns;
    if (pureFns_json.is_array()) {
      for (const auto& fn : pureFns_json)
        if (fn.is_string()) pureFns.push_back(fn.get<std::string>());
    }
    ops::impl_buchar_lower_member_expr(C, node,
        args.value("objectField", "OBJECT"),
        args.value("memberField", "member_name"),
        builtinFns,
        pureFns);
    return true;
  }

  if (opName == "buchar_lower_call") {
    const auto& builtinFns_json = args.contains("builtinFns") ? args["builtinFns"] : nlohmann::json{};
    std::vector<std::pair<std::string, std::string>> builtinFns;
    if (builtinFns_json.is_object()) {
      for (auto& [k, v] : builtinFns_json.items())
        if (v.is_string()) builtinFns.emplace_back(k, v.get<std::string>());
    }
    const auto& pureFns_json = args.contains("pureFns") ? args["pureFns"] : nlohmann::json{};
    std::vector<std::string> pureFns;
    if (pureFns_json.is_array()) {
      for (const auto& fn : pureFns_json)
        if (fn.is_string()) pureFns.push_back(fn.get<std::string>());
    }
    ops::impl_buchar_lower_call(C, node,
        args.value("calleeField",    "CALLEE"),
        args.value("argumentsField", "ARGS"),
        builtinFns,
        pureFns);
    return true;
  }

  if (opName == "buchar_lower_binary_op") {
    ops::impl_buchar_lower_binary_op(C, node,
        args.value("operField", "op"),
        args.value("lhsField",  "LHS"),
        args.value("rhsField",  "RHS"),
        args.value("stringConcatFn", ""),
        args.value("stringEqFn",     ""));
    return true;
  }

  if (opName == "buchar_lower_match") {
    ops::impl_buchar_lower_match(
        C, node, args.value("valueField", "VALUE"),
        args.value("caseItemsField", "ITEMS"),
        args.value("selectorsField", "SELECTORS"),
        args.value("statementField", "BODY"),
        args.value("otherwiseField", "OTHERWISE"));
    return true;
  }

  if (opName == "buchar_lower_identifier") {
    ops::impl_buchar_lower_identifier(C, node,
        args.value("roleField", "role"),
        args.value("addrRole",  "assignment_target"),
        {});
    return true;
  }

  if (opName == "buchar_lower_ref_expr") {
    ops::impl_buchar_lower_ref_expr(C, node,
        args.value("operandField", "OPERAND"));
    return true;
  }

  if (opName == "buchar_lower_assign") {
    const auto& clone_json = args.contains("collectionCloneFns")
                                 ? args["collectionCloneFns"] : nlohmann::json{};
    std::vector<std::pair<std::string, std::string>> collectionCloneFns;
    if (clone_json.is_object()) {
      for (auto& [k, v] : clone_json.items())
        if (v.is_string()) collectionCloneFns.emplace_back(k, v.get<std::string>());
    }
    ops::impl_buchar_lower_assign(C, node,
        args.value("lhsField", "TARGET"),
        args.value("rhsField", "VALUE"),
        args.value("setFillRangeFn",     ""),
        collectionCloneFns);
    return true;
  }

  return false;
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_dynamic_lower — DynamicLowerFn entry point.
// ─────────────────────────────────────────────────────────────────────────────
bool buchar_dynamic_lower(
    const ::bucle::ast::BaseASTNode&    root,
    const ::bucle::sem::Context&        sem,
    ::bucle::bir::Module&               out,
    const ::bucle::lower::LoweringPackage& package,
    std::string&                        err) {
  Context C(out, &sem);
  C.sourcePath = package.sourcePath;
  ::bucle::lower::LoweringInterpreter interp(C, package);
  return interp.lower(root, err);
}

} // namespace bucle::langs::buchar::lowering
