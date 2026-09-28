// =============================================
// File: languages\bubas\lowering\src\package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/lowering/package.hpp>

#include <bucle/compiler/dyn-lower/execution.hpp>
#include <nlohmann/json.hpp>

namespace bucle::langs::bubas::lowering {
namespace {

::bucle::lower::LoweringPackage build_package() {
  ::bucle::lower::LoweringPackage package;
  package.language = "bubas";
  package.contractVersion = 1;
  package.cppNamespace = "bucle::langs::bubas::lowering";
  package.generatedOutRoot = "out/generated/languages/bubas/lowering";
  package.hooksDecl = ::nlohmann::json::parse("{}");

  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_bubas_array_access";
      step.args = ::nlohmann::json::parse("{\"indexField\":\"INDEX\",\"roleField\":\"role\",\"varField\":\"ARRAY_VAR\"}");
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
      step.op = "lower_bubas_assign";
      step.args = ::nlohmann::json::parse("{\"targetField\":\"TARGET\",\"valueField\":\"VALUE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["AssignmentASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_bubas_binary_op";
      step.args = ::nlohmann::json::parse("{\"lhsField\":\"LHS\",\"opField\":\"oper\",\"rhsField\":\"RHS\"}");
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
      step.op = "lower_bubas_command_count";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["CommandCountASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_bubas_dim";
      step.args = ::nlohmann::json::parse("{\"dimsField\":\"DIMENSIONS\",\"identField\":\"IDENT\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["DimStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_sm_for";
      step.args = ::nlohmann::json::parse("{\"fromField\":\"FROM\",\"stepField\":\"STEP\",\"toField\":\"TO\",\"varField\":\"VARIABLE\"}");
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
      step.op = "lower_bubas_fn_call";
      step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGUMENTS\",\"calleeField\":\"CALLEE\"}");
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
      step.op = "lower_bubas_def_fn";
      step.args = ::nlohmann::json::parse("{\"bodyField\":\"BODY\",\"nameField\":\"NAME\",\"paramsField\":\"PARAMETERS\"}");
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
      step.op = "lower_sm_gosub";
      step.args = ::nlohmann::json::parse("{\"targetField\":\"TARGET\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["GosubStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_sm_goto";
      step.args = ::nlohmann::json::parse("{\"targetField\":\"TARGET\"}");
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
      step.op = "lower_bubas_identifier";
      step.args = ::nlohmann::json::parse("{\"identField\":\"identifier\",\"roleField\":\"role\"}");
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
      step.op = "lower_basic_if";
      step.args = ::nlohmann::json::parse("{\"conditionField\":\"CONDITION\",\"thenField\":\"THEN_BRANCH\"}");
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
      step.op = "lower_bubas_input";
      step.args = ::nlohmann::json::parse("{\"targetField\":\"TARGET\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["InputStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_bubas_msec";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["MillisecondsASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_sm_next";
      step.args = ::nlohmann::json::parse("{\"varField\":\"VARIABLE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["NextStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_f64_const";
      step.args = ::nlohmann::json::parse("{\"valueField\":\"value\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["NumberASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_bubas_numeric_unary_fn";
      step.args = ::nlohmann::json::parse("{\"argField\":\"ARG\",\"nameField\":\"name\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["NumericUnaryFunctionASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_basic_print";
      step.args = ::nlohmann::json::parse("{\"printNlFn\":\"bubas_print_newline\",\"printNumFn\":\"bubas_print_number\",\"printStrFn\":\"bubas_print_string\",\"printTabFn\":\"bubas_print_tab\",\"sequenceField\":\"SEQUENCE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["PrintStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_sm_program";
      step.args = ::nlohmann::json::parse("{\"linesField\":\"LINES\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ProgramBlockASTNode"] = std::move(hook);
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
    package.nodeHooks["ProgramLineASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_bubas_rnd";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["RandomNumberASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_sm_return";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ReturnStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_bubas_shell";
      step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGUMENTS\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ShellCallASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_basic_stop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["StopStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_bubas_string_literal";
      step.args = ::nlohmann::json::parse("{\"valueField\":\"text\"}");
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
      step.op = "lower_bubas_string_arg_numeric_fn";
      step.args = ::nlohmann::json::parse("{\"argField\":\"ARG\",\"nameField\":\"name\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["StringArgNumericFunctionASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_bubas_string_unary_fn";
      step.args = ::nlohmann::json::parse("{\"argField\":\"ARG\",\"nameField\":\"name\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["StringUnaryFunctionASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_bubas_ticks";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["TicksASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_bubas_timer";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["TimerASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_f64_unary";
      step.args = ::nlohmann::json::parse("{\"operField\":\"oper\",\"operandField\":\"OPERAND\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["UnaryOperatorASTNode"] = std::move(hook);
  }

  return package;
}

} // namespace

const ::bucle::lower::LoweringPackage& get_bubas_lowering_package() {
  static const ::bucle::lower::LoweringPackage package = build_package();
  return package;
}

namespace {
struct LowerPackageRegistrar {
  LowerPackageRegistrar() {
    ::bucle::lower::registerPrebuiltLoweringPackage(
      "bubas",
      &get_bubas_lowering_package);
  }
} g_lower_package_registrar;
} // namespace

} // namespace bucle::langs::bubas::lowering
