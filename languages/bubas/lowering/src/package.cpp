// =============================================
// File: languages\bubas\lowering\src\package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/lowering/package.hpp>

#include <bucle/compiler/dyn-lower/execution.hpp>
#include <nlohmann/json.hpp>

namespace bucle::langs::bubas::lowering {
namespace {

::bucle::lower::LoweringPackage build_package() {
  ::bucle::lower::LoweringPackage package;
  package.language        = "bubas";
  package.contractVersion = 1;
  package.cppNamespace    = "bucle::langs::bubas::lowering";
  package.generatedOutRoot = "out/generated/languages/bubas/lowering";
  package.hooksDecl       = ::nlohmann::json::parse("{}");

  // ---- BIR-1: LET, PRINT, STOP ----
  // Helper lambda: build a single-step node hook.
  auto hook = [&](const char* node, const char* mode, const char* op,
                  ::nlohmann::json args) {
    ::bucle::lower::LoweringNodeHook h;
    h.mode = mode;
    h.hook = "";
    ::bucle::lower::LoweringInstruction step;
    step.op   = op;
    step.args = std::move(args);
    h.steps.push_back(std::move(step));
    package.nodeHooks[node] = std::move(h);
  };

  hook("NumberASTNode",   "expr", "emit_f64_const",
       ::nlohmann::json::parse(R"({"valueField":"value"})"));
  hook("StringASTNode",   "expr", "lower_bubas_string_literal",
       ::nlohmann::json::parse(R"({"valueField":"text"})"));
  hook("IdentifierASTNode", "expr", "lower_bubas_identifier",
       ::nlohmann::json::parse(
         R"({"identField":"identifier","roleField":"role"})"));
  hook("UnaryOperatorASTNode",  "expr", "emit_f64_unary",
       ::nlohmann::json::parse(R"({"operField":"oper","operandField":"OPERAND"})"));
  hook("BinaryOperatorASTNode", "expr", "lower_bubas_binary_op",
       ::nlohmann::json::parse(R"({"opField":"oper","lhsField":"LHS","rhsField":"RHS"})"));
  hook("AssignmentASTNode",     "stmt", "lower_bubas_assign",
       ::nlohmann::json::parse(R"({"targetField":"TARGET","valueField":"VALUE"})"));
  hook("StopStatementASTNode",  "stmt", "lower_basic_stop",
       ::nlohmann::json::object());
  hook("PrintStatementASTNode", "stmt", "lower_basic_print",
       ::nlohmann::json::parse(
         R"({"sequenceField":"SEQUENCE","printNumFn":"bubas_print_number",)"
         R"("printStrFn":"bubas_print_string","printNlFn":"bubas_print_newline",)"
         R"("printTabFn":"bubas_print_tab"})"));
  hook("ProgramBlockASTNode",   "stmt", "lower_sm_program",
       ::nlohmann::json::parse(R"({"linesField":"LINES"})"));
  // ---- BIR-4: FOR / NEXT ----
  hook("ForStatementASTNode",  "stmt", "lower_sm_for",
       ::nlohmann::json::parse(
         R"({"varField":"VARIABLE","fromField":"FROM","toField":"TO","stepField":"STEP"})"));
  hook("NextStatementASTNode", "stmt", "lower_sm_next",
       ::nlohmann::json::parse(R"({"varField":"VARIABLE"})"));
  // ---- BIR-3: GOTO / GOSUB / RETURN ----
  hook("GotoStatementASTNode",   "stmt", "lower_sm_goto",
       ::nlohmann::json::parse(R"({"targetField":"TARGET"})"));
  hook("GosubStatementASTNode",  "stmt", "lower_sm_gosub",
       ::nlohmann::json::parse(R"({"targetField":"TARGET"})"));
  hook("ReturnStatementASTNode", "stmt", "lower_sm_return",
       ::nlohmann::json::object());
  hook("ProgramLineASTNode",    "stmt", "lower_sequence_stmts",
       ::nlohmann::json::parse(R"({"sequenceField":"STATEMENTS"})"));
  // ---- BIR-2: IF/THEN ----
  hook("IfStatementASTNode", "stmt", "lower_basic_if",
       ::nlohmann::json::parse(
         R"({"conditionField":"CONDITION","thenField":"THEN_BRANCH"})"));
  // ---- BIR-5: Arrays ----
  hook("DimStatementASTNode", "stmt", "lower_bubas_dim",
       ::nlohmann::json::parse(
         R"({"identField":"IDENT","dimsField":"DIMENSIONS"})"));
  hook("ArrayAccessASTNode", "expr", "lower_bubas_array_access",
       ::nlohmann::json::parse(
         R"({"varField":"ARRAY_VAR","indexField":"INDEX","roleField":"role"})"));
  // ---- BIR-6: String operations ----
  hook("StringUnaryFunctionASTNode", "expr", "lower_bubas_string_unary_fn",
       ::nlohmann::json::parse(R"({"nameField":"name","argField":"ARG"})"));
  hook("StringArgNumericFunctionASTNode", "expr", "lower_bubas_string_arg_numeric_fn",
       ::nlohmann::json::parse(R"({"nameField":"name","argField":"ARG"})"));
  // ---- BIR-7: User-defined functions ----
  hook("FunctionDeclarationASTNode", "stmt", "lower_bubas_def_fn",
       ::nlohmann::json::parse(
         R"({"nameField":"NAME","paramsField":"PARAMETERS","bodyField":"BODY"})"));
  hook("FunctionCallASTNode", "expr", "lower_bubas_fn_call",
       ::nlohmann::json::parse(
         R"({"calleeField":"CALLEE","argumentsField":"ARGUMENTS"})"));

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
