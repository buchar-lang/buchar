// =============================================
// File: languages\pascalli\lowering\src\package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/lowering/package.hpp>

#include <bucle/compiler/dyn-lower/execution.hpp>
#include <nlohmann/json.hpp>

namespace bucle::langs::pascalli::lowering {
namespace {

::bucle::lower::LoweringPackage build_package() {
  ::bucle::lower::LoweringPackage package;
  package.language = "pascalli";
  package.contractVersion = 1;
  package.cppNamespace = "bucle::langs::pascalli::lowering";
  package.generatedOutRoot = "out/generated/languages/pascalli/lowering";
  package.logicalShiftRight = true;
  package.shortCircuitNode = "BinaryOperatorASTNode";
  package.shortCircuitOperField = "oper";
  package.shortCircuitRhsField = "RHS";
  package.hooksDecl = ::nlohmann::json::parse("{}");

  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_address_of";
      step.args = ::nlohmann::json::parse("{\"varField\":\"VARIABLE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["AddressOfASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_array_access";
      step.args = ::nlohmann::json::parse("{\"arrayVarField\":\"ARRAY_VAR\",\"indexField\":\"INDEX\",\"roleField\":\"role\",\"stringIndexBase\":1}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ArrayAccessASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_assign";
      step.args = ::nlohmann::json::parse("{\"lhsField\":\"LHS\",\"rhsField\":\"RHS\",\"setFillRangeFn\":\"pascal_set_fill_range\",\"stringAppend\":{\"binaryNode\":\"BinaryOperatorASTNode\",\"callArgsField\":\"ARGUMENTS\",\"identifierNode\":\"IdentifierASTNode\",\"lhsField\":\"LHS\",\"operField\":\"oper\",\"rhsField\":\"RHS\"}}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["AssignmentStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_binary_op";
      step.args = ::nlohmann::json::parse("{\"arcOwnedStrings\":true,\"lhsField\":\"LHS\",\"operField\":\"oper\",\"preferStringViews\":false,\"rhsField\":\"RHS\",\"stringConcatFn\":\"pascal_string_concat\",\"stringEqFn\":\"pascal_string_eq\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["BinaryOperatorASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_const_i1";
      step.args = ::nlohmann::json::parse("{\"value\":{\"kind\":\"scalar_field\",\"name\":\"value\"}}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["BooleanASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_case";
      step.args = ::nlohmann::json::parse("{\"caseItemsField\":\"CASE_ITEMS\",\"otherwiseField\":\"OTHERWISE\",\"selectorsField\":\"SELECTORS\",\"statementField\":\"STATEMENT\",\"valueField\":\"VALUE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["CaseStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_sequence_stmts";
      step.args = ::nlohmann::json::parse("{\"sequenceField\":\"STATEMENTS\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["CompoundStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_deref";
      step.args = ::nlohmann::json::parse("{\"ptrField\":\"POINTER\",\"roleField\":\"role\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["DereferenceASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_dispose_stmt";
      step.args = ::nlohmann::json::parse("{\"ptrVarField\":\"POINTER_VAR\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["DisposeStmtASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_field_access";
      step.args = ::nlohmann::json::parse("{\"fieldNameField\":\"FIELD_NAME\",\"recordVarField\":\"RECORD_VAR\",\"roleField\":\"role\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["FieldAccessASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_for";
      step.args = ::nlohmann::json::parse("{\"bodyField\":\"BODY\",\"conditionField\":\"CONDITION\",\"initField\":\"INITIALIZATION\",\"stepValueField\":\"STEP_VALUE\",\"varField\":\"VARIABLE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ForStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_call";
      step.args = ::nlohmann::json::parse("{\"arcOwnedResults\":true,\"argumentsField\":\"ARGUMENTS\",\"builtinFns\":{\"Abs\":\"pascal_abs_i64\",\"AbsReal\":\"pascal_abs_f64\",\"ArcEnsure\":\"pascal_string_ensure\",\"ArgumentString\":\"bucle_args_get\",\"Concat\":\"pascal_string_concat\",\"Copy\":\"pascal_string_copy\",\"Delete\":\"pascal_string_delete\",\"Insert\":\"pascal_string_insert\",\"Length\":\"pascal_string_length\",\"Ord\":\"pascal_ord_bool\",\"Pos\":\"pascal_string_pos\",\"ProcessCapture\":\"bucle_proc_capture\",\"ProcessRun\":\"bucle_proc_run\",\"Round\":\"pascal_round\",\"Sqrt\":\"pascal_sqrt\",\"Trunc\":\"pascal_trunc\"},\"calleeField\":\"CALLEE\",\"preferStringViews\":false}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["FunctionCallASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_routine_decl";
      step.args = ::nlohmann::json::parse("{\"identField\":\"IDENT\",\"implField\":\"IMPLEMENTATION\",\"parametersField\":\"PARAMETERS\",\"returnTypeField\":\"RETURNTYPE\",\"routineKind\":\"Function\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["FunctionDeclarationASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_goto";
      step.args = ::nlohmann::json::parse("{\"labelField\":\"LABEL\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["GotoStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "load_symbol_value";
      step.args = ::nlohmann::json::parse("{\"addrRole\":\"variable_assignment_lhs\",\"arcOwnedResults\":true,\"inputFns\":{\"ArgumentCount\":\"bucle_args_count\",\"CycleCount\":\"bucle_time_cycles\",\"InputLn\":\"read_line\",\"MonotonicSeconds\":\"bucle_time_monotonic_seconds\",\"UnixMilliseconds\":\"bucle_time_unix_ms\"},\"roleField\":\"role\",\"stringFromLiteralFn\":\"pascal_string_from_literal\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["IdentifierASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_if";
      step.args = ::nlohmann::json::parse("{\"conditionField\":\"CONDITION\",\"elseField\":\"ELSE_BRANCH\",\"thenField\":\"THEN_BRANCH\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["IfStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_label_entry";
      step.args = ::nlohmann::json::parse("{\"labelField\":\"LABEL\",\"statementField\":\"STATEMENT\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["LabelEntryPointASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_loop_ctrl";
      step.args = ::nlohmann::json::parse("{\"typeField\":\"type\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["LoopControlStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_new_stmt";
      step.args = ::nlohmann::json::parse("{\"ptrVarField\":\"POINTER_VAR\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["NewStmtASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_nil";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["NilLiteralASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_number_const";
      step.args = ::nlohmann::json::parse("{\"valueField\":\"value\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["NumberASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_call_stmt";
      step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGUMENTS\",\"builtinFns\":{\"ArcEnsure\":\"pascal_string_ensure\",\"Delete\":\"pascal_string_delete\",\"Insert\":\"pascal_string_insert\"},\"calleeField\":\"CALLEE\",\"newlineFn\":\"write_newline\",\"preferStringViews\":false,\"readFns\":{\"fixed-string\":\"read_line\",\"integer\":\"read_i64\",\"real\":\"read_f64\",\"string\":\"read_line\"},\"writeFns\":{\"boolean\":\"write_bool\",\"byte\":\"write_i64\",\"cardinal\":\"write_i64\",\"char\":\"write_char_i64\",\"integer\":\"write_i64\",\"longword\":\"write_i64\",\"real\":\"write_f64\",\"shortint\":\"write_i64\",\"string\":\"write_cstr\",\"subrange\":\"write_i64\",\"word\":\"write_i64\"}}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ProcedureCallStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_routine_decl";
      step.args = ::nlohmann::json::parse("{\"identField\":\"IDENT\",\"implField\":\"IMPLEMENTATION\",\"parametersField\":\"PARAMETERS\",\"routineKind\":\"Procedure\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ProcedureDeclarationASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_program";
      step.args = ::nlohmann::json::parse("{\"declarationsField\":\"DECLARATIONS\",\"mainField\":\"MAIN\",\"routineDeclNodeTypes\":[\"ProcedureDeclarationASTNode\",\"FunctionDeclarationASTNode\"],\"runtimeInitFns\":[\"pascal_strings_init\"]}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ProgramDeclarationASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_repeat";
      step.args = ::nlohmann::json::parse("{\"bodyField\":\"BODY\",\"conditionField\":\"CONDITION\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["RepeatStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_set_literal";
      step.args = ::nlohmann::json::parse("{\"elementsField\":\"ELEMENTS\",\"setFillRangeFn\":\"pascal_set_fill_range\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["SetLiteralASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_const_cstr";
      step.args = ::nlohmann::json::parse("{\"arcOwned\":true,\"stringFromLiteralFn\":\"pascal_string_from_literal\",\"value\":{\"kind\":\"scalar_field\",\"name\":\"text\"}}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["StringASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_unary_op";
      step.args = ::nlohmann::json::parse("{\"operField\":\"oper\",\"operandField\":\"OPERAND\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["UnaryOperatorASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_unit";
      step.args = ::nlohmann::json::parse("{\"finalField\":\"FINALIZATION\",\"implField\":\"IMPLEMENTATION\",\"initField\":\"INITIALIZATION\",\"nameField\":\"NAME\",\"routineDeclNodeTypes\":[\"ProcedureDeclarationASTNode\",\"FunctionDeclarationASTNode\"],\"runtimeInitFns\":[\"pascal_strings_init\"]}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["UnitDeclarationASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_sequence_stmts";
      step.args = ::nlohmann::json::parse("{\"sequenceField\":\"VARIABLES\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["VarDeclarationBlockASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "alloca_decl_idents";
      step.args = ::nlohmann::json::parse("{\"identifiersField\":\"IDENTIFIERS\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["VarDeclarationItemASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_while";
      step.args = ::nlohmann::json::parse("{\"bodyField\":\"BODY\",\"conditionField\":\"CONDITION\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["WhileStatementASTNode"] = std::move(hook);
  }

  return package;
}

} // namespace

const ::bucle::lower::LoweringPackage& get_pascalli_lowering_package() {
  static const ::bucle::lower::LoweringPackage package = build_package();
  return package;
}

namespace {
struct LowerPackageRegistrar {
  LowerPackageRegistrar() {
    ::bucle::lower::registerPrebuiltLoweringPackage(
      "pascalli",
      &get_pascalli_lowering_package);
  }
} g_lower_package_registrar;
} // namespace

} // namespace bucle::langs::pascalli::lowering
