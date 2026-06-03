// =============================================
// File: languages\buchar\lowering\src\package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/lowering/package.hpp>

#include <bucle/compiler/dyn-lower/execution.hpp>
#include <nlohmann/json.hpp>

namespace bucle::langs::buchar::lowering {
namespace {

::bucle::lower::LoweringPackage build_package() {
  ::bucle::lower::LoweringPackage package;
  package.language = "buchar";
  package.contractVersion = 1;
  package.cppNamespace = "bucle::langs::buchar::lowering";
  package.generatedOutRoot = "out/generated/languages/buchar/lowering";
  package.hooksDecl = ::nlohmann::json::parse("{}");

  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_def_fn";
      step.args = ::nlohmann::json::parse("{\"bodyField\":\"BODY\",\"nameField\":\"NAME\",\"paramsField\":\"PARAMS\",\"returnTypeField\":\"RETURN_TYPE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["DefFunctionDeclASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_assign";
      step.args = ::nlohmann::json::parse("{\"lhsField\":\"TARGET\",\"rhsField\":\"VALUE\",\"setFillRangeFn\":\"\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["AssignmentASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["LetSymbolicDeclASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "load_symbol_value";
      step.args = ::nlohmann::json::parse("{\"addrRole\":\"assignment_target\",\"inputFns\":[],\"roleField\":\"role\"}");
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
      step.op = "lower_while";
      step.args = ::nlohmann::json::parse("{\"bodyField\":\"BODY\",\"conditionField\":\"COND\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["WhileASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["BasedimDeclASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_binary_op";
      step.args = ::nlohmann::json::parse("{\"lhsField\":\"LHS\",\"operField\":\"op\",\"rhsField\":\"RHS\",\"stringConcatFn\":\"buchar_string_concat\",\"stringEqFn\":\"buchar_string_eq\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["BinaryOpASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_const_i1";
      step.args = ::nlohmann::json::parse("{\"value\":{\"kind\":\"scalar_field\",\"name\":\"text\"}}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["BoolLiteralASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_call";
      step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGS\",\"builtinFns\":{\"Abs\":\"fabs\",\"CastFloat\":\"buchar_cast_to_f64\",\"CastInt\":\"buchar_cast_to_i64\",\"Cos\":\"cos\",\"Exp\":\"exp\",\"Input\":\"buchar_input\",\"Length\":\"buchar_string_length\",\"Ln\":\"log\",\"Log10\":\"log10\",\"Max\":\"fmax\",\"Min\":\"fmin\",\"Print\":\"buchar_print_i64\",\"PrintBool\":\"buchar_print_bool\",\"PrintBoolNoEol\":\"buchar_print_bool_noeol\",\"PrintF64\":\"buchar_print_f64\",\"PrintF64NoEol\":\"buchar_print_f64_noeol\",\"PrintNewline\":\"write_newline\",\"PrintNoEol\":\"buchar_print_i64_noeol\",\"PrintSep\":\"buchar_print_sep\",\"PrintString\":\"buchar_print_string\",\"PrintStringNoEol\":\"buchar_print_string_noeol\",\"Sin\":\"sin\",\"Sqrt\":\"sqrt\",\"Tan\":\"tan\"},\"calleeField\":\"CALLEE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["CallASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["DimDeclASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_if";
      step.args = ::nlohmann::json::parse("{\"conditionField\":\"COND\",\"elseField\":\"ELSE_BODY\",\"thenField\":\"THEN_BODY\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["IfASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_value_decl";
      step.args = ::nlohmann::json::parse("{\"mutable\":false,\"nameField\":\"NAME\",\"typeField\":\"TYPE\",\"valueField\":\"VALUE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["LetValueDeclASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_return";
      step.args = ::nlohmann::json::parse("{\"valueField\":\"VALUE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ReturnASTNode"] = std::move(hook);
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
    package.nodeHooks["NumberLiteralASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_program";
      step.args = ::nlohmann::json::parse("{\"declsField\":\"DECLS\",\"runtimeInitFns\":[]}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ProgramASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_seq_item_decl";
      step.args = ::nlohmann::json::parse("{\"itemField\":\"ITEM\",\"nextField\":\"NEXT\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["SequenceItemASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["SetbaseDeclASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_stmt_sequence";
      step.args = ::nlohmann::json::parse("{\"nextField\":\"NEXT\",\"stmtField\":\"STMT\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["StmtItemASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_const_cstr";
      step.args = ::nlohmann::json::parse("{\"stringFromLiteralFn\":\"buchar_string_from_literal\",\"value\":{\"kind\":\"scalar_field\",\"name\":\"text\"}}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["StringLiteralASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_unary_op";
      step.args = ::nlohmann::json::parse("{\"operField\":\"op\",\"operandField\":\"OPERAND\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["UnaryOpASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_value_decl";
      step.args = ::nlohmann::json::parse("{\"mutable\":true,\"nameField\":\"NAME\",\"typeField\":\"TYPE\",\"valueField\":\"VALUE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["VarValueDeclASTNode"] = std::move(hook);
  }

  return package;
}

} // namespace

const ::bucle::lower::LoweringPackage& get_buchar_lowering_package() {
  static const ::bucle::lower::LoweringPackage package = build_package();
  return package;
}

namespace {
struct LowerPackageRegistrar {
  LowerPackageRegistrar() {
    ::bucle::lower::registerPrebuiltLoweringPackage(
      "buchar",
      &get_buchar_lowering_package);
  }
} g_lower_package_registrar;
} // namespace

} // namespace bucle::langs::buchar::lowering
