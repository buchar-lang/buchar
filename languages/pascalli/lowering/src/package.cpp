// =============================================
// File: languages\pascalli\lowering\src\package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/lowering/package.hpp>

#include <bucle/lower/execution.hpp>
#include <nlohmann/json.hpp>

namespace bucle::langs::pascalli::lowering {
namespace {

::bucle::lower::LoweringPackage build_package() {
  ::bucle::lower::LoweringPackage package;
  package.language = "pascalli";
  package.contractVersion = 1;
  package.cppNamespace = "bucle::langs::pascalli::lowering";
  package.generatedOutRoot = "out/generated/languages/pascalli/lowering";
  package.hooksDecl = ::nlohmann::json::parse("{\"lower_assignment_statement\":{\"description\":\"Lower RHS expr, lower LHS addr, emit store.\"},\"lower_binary_operator\":{\"description\":\"Emit integer or floating-point arithmetic and comparison, type-dispatched via resolved types.\"},\"lower_case_statement\":{\"description\":\"Lower EXPR, create one block per case item, emit comparison chain, lower bodies.\"},\"lower_compound_statement\":{\"description\":\"Iterate STATEMENTS via forEachSequenceItem; bypass terminator guard for LabelEntryPointASTNode.\"},\"lower_for_statement\":{\"description\":\"Lower init, create header/body/step/exit blocks, push loop context, lower BODY.\"},\"lower_function_call\":{\"description\":\"Emit call_v using args already in val[] (post-order guarantee). Resolves callee via symToFn.\"},\"lower_function_declaration\":{\"description\":\"Create BIR Function with return type, register in symToFn, call lowerSubroutineBody.\"},\"lower_goto_statement\":{\"description\":\"Get-or-create label block, emit unconditional br if current block is unterminated.\"},\"lower_identifier\":{\"description\":\"Load from symbol slot, function result slot, or constant fold, using resolved symbol and role.\"},\"lower_if_statement\":{\"description\":\"Lower CONDITION, create then/else/merge blocks, emit cond_br, lower branches.\"},\"lower_label_entry_point\":{\"description\":\"Emit fall-through br if unterminated, position builder at label block, lower attached statement.\"},\"lower_loop_control_statement\":{\"description\":\"Emit br to loop exit (break) or loop header/step (continue) from the top of loopStack.\"},\"lower_number_node\":{\"description\":\"Emit const_i64 or const_f64 depending on resolved semantic type.\"},\"lower_procedure_call_statement\":{\"description\":\"Dispatch write/writeln to typed output shims, or emit call_v for user-defined procedures.\"},\"lower_procedure_declaration\":{\"description\":\"Create BIR Function, register in symToFn, call lowerSubroutineBody unless forward/external.\"},\"lower_program_declaration\":{\"description\":\"Ensure main function, walk DECLARATIONS (proc/func/var), lower MAIN compound statement.\"},\"lower_repeat_statement\":{\"description\":\"Create body/cond/exit blocks, push loop context, lower BODY and CONDITION.\"},\"lower_unary_operator\":{\"description\":\"Emit negation or bitwise/boolean NOT, type-dispatched via resolved type.\"},\"lower_var_declaration_block\":{\"description\":\"Iterate VARIABLES and dispatch each item to lower_var_declaration_item.\"},\"lower_var_declaration_item\":{\"description\":\"Iterate IDENTIFIERS and ensure an alloca slot for each resolved symbol.\"},\"lower_while_statement\":{\"description\":\"Create header/body/exit blocks, push loop context, lower CONDITION and BODY.\"}}");

  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "lower_assignment_statement";
    package.nodeHooks["AssignmentStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "lower_function_call";
    package.nodeHooks["FunctionCallASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "lower_program_declaration";
    package.nodeHooks["ProgramDeclarationASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "lower_for_statement";
    package.nodeHooks["ForStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "lower_binary_operator";
    package.nodeHooks["BinaryOperatorASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "lower_if_statement";
    package.nodeHooks["IfStatementASTNode"] = std::move(hook);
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
    hook.hook = "lower_function_declaration";
    package.nodeHooks["FunctionDeclarationASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "lower_case_statement";
    package.nodeHooks["CaseStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "lower_compound_statement";
    package.nodeHooks["CompoundStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "lower_goto_statement";
    package.nodeHooks["GotoStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "lower_identifier";
    package.nodeHooks["IdentifierASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "lower_var_declaration_block";
    package.nodeHooks["VarDeclarationBlockASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "lower_label_entry_point";
    package.nodeHooks["LabelEntryPointASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "lower_loop_control_statement";
    package.nodeHooks["LoopControlStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "lower_unary_operator";
    package.nodeHooks["UnaryOperatorASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "lower_number_node";
    package.nodeHooks["NumberASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "lower_procedure_call_statement";
    package.nodeHooks["ProcedureCallStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "lower_procedure_declaration";
    package.nodeHooks["ProcedureDeclarationASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "lower_repeat_statement";
    package.nodeHooks["RepeatStatementASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_const_cstr";
      step.args = ::nlohmann::json::parse("{\"value\":{\"kind\":\"scalar_field\",\"name\":\"text\"}}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["StringASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "lower_var_declaration_item";
    package.nodeHooks["VarDeclarationItemASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "lower_while_statement";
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
