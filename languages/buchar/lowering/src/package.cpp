// =============================================
// File: languages\buchar\lowering\src\package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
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
  package.unsignedIntegers = true;
  package.shortCircuitNode = "BinaryOpASTNode";
  package.shortCircuitOperField = "op";
  package.shortCircuitRhsField = "RHS";
  package.bigIntFromI64Fn = "buchar_bigint_from_i64";
  package.bigIntFromU64Fn = "buchar_bigint_from_u64";
  package.bigIntFromDecimalFn = "buchar_bigint_from_decimal";
  package.hooksDecl = ::nlohmann::json::parse("{}");

  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_array_construct";
      step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGS\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ArrayConstructorASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_list_construct";
      step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ELEMENTS\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ArrayLiteralASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ArrayTypeASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_assign";
      step.args = ::nlohmann::json::parse("{\"collectionCloneFns\":{\"assoc\":\"buchar_assoc_clone\",\"assoc_assign\":\"buchar_assoc_assign\",\"dynarray\":\"buchar_dynarray_clone\",\"dynarray_assign\":\"buchar_dynarray_assign\",\"dynarray_dimension_or\":\"buchar_dynarray_dimension_or\",\"dynarray_flat_addr\":\"buchar_dynarray_flat_addr\",\"dynarray_len\":\"buchar_dynarray_len\",\"dynarray_length_error\":\"buchar_collection_convert_length_error\",\"dynarray_mark_assoc\":\"buchar_dynarray_mark_assoc\",\"dynarray_mark_dynarray\":\"buchar_dynarray_mark_dynarray\",\"dynarray_mark_list\":\"buchar_dynarray_mark_list\",\"dynarray_mark_set\":\"buchar_dynarray_mark_set\",\"dynarray_mark_string\":\"buchar_dynarray_mark_string\",\"dynarray_mark_witness\":\"buchar_dynarray_mark_witness\",\"dynarray_new_shaped\":\"buchar_dynarray_new_shaped\",\"list\":\"buchar_list_clone\",\"list_assign\":\"buchar_list_assign\",\"set\":\"buchar_set_clone\",\"set_assign\":\"buchar_set_assign\",\"sparsearray\":\"buchar_sparsearray_clone\",\"sparsearray_assign\":\"buchar_sparsearray_assign\",\"sparsematrix\":\"buchar_sparsematrix_clone\",\"sparsematrix_assign\":\"buchar_sparsematrix_assign\",\"variant_copyin\":\"buchar_variant_copyin\",\"variant_destroy\":\"buchar_variant_destroy\",\"variant_retain\":\"buchar_variant_retain\"},\"lhsField\":\"TARGET\",\"rhsField\":\"VALUE\",\"setFillRangeFn\":\"\"}");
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
      step.op = "buchar_lower_assoc_construct";
      step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGS\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["AssocConstructorASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["AssocTypeASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_aug_assign";
      step.args = ::nlohmann::json::parse("{\"collectionCloneFns\":{\"assoc\":\"buchar_assoc_clone\",\"assoc_assign\":\"buchar_assoc_assign\",\"dynarray\":\"buchar_dynarray_clone\",\"dynarray_assign\":\"buchar_dynarray_assign\",\"dynarray_dimension_or\":\"buchar_dynarray_dimension_or\",\"dynarray_flat_addr\":\"buchar_dynarray_flat_addr\",\"dynarray_len\":\"buchar_dynarray_len\",\"dynarray_length_error\":\"buchar_collection_convert_length_error\",\"dynarray_mark_assoc\":\"buchar_dynarray_mark_assoc\",\"dynarray_mark_dynarray\":\"buchar_dynarray_mark_dynarray\",\"dynarray_mark_list\":\"buchar_dynarray_mark_list\",\"dynarray_mark_set\":\"buchar_dynarray_mark_set\",\"dynarray_mark_string\":\"buchar_dynarray_mark_string\",\"dynarray_mark_witness\":\"buchar_dynarray_mark_witness\",\"dynarray_new_shaped\":\"buchar_dynarray_new_shaped\",\"list\":\"buchar_list_clone\",\"list_assign\":\"buchar_list_assign\",\"set\":\"buchar_set_clone\",\"set_assign\":\"buchar_set_assign\",\"sparsearray\":\"buchar_sparsearray_clone\",\"sparsearray_assign\":\"buchar_sparsearray_assign\",\"sparsematrix\":\"buchar_sparsematrix_clone\",\"sparsematrix_assign\":\"buchar_sparsematrix_assign\",\"variant_copyin\":\"buchar_variant_copyin\",\"variant_destroy\":\"buchar_variant_destroy\",\"variant_retain\":\"buchar_variant_retain\"},\"opField\":\"op\",\"setFillRangeFn\":\"\",\"targetField\":\"TARGET\",\"valueField\":\"VALUE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["AugAssignASTNode"] = std::move(hook);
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
      step.op = "buchar_lower_binary_op";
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
      step.op = "buchar_lower_call";
      step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGS\",\"builtinFns\":{\"Abs\":\"buchar_abs_i64\",\"AbsReal\":\"bucle_math_abs_f64\",\"Acos\":\"bucle_math_acos\",\"ArcDelete\":\"buchar_string_ref_delete\",\"ArcInsert\":\"buchar_string_ref_insert\",\"ArcReserve\":\"buchar_string_reserve\",\"ArgumentCount\":\"bucle_args_count\",\"ArgumentString\":\"bucle_args_get\",\"Asin\":\"bucle_math_asin\",\"Atan\":\"bucle_math_atan\",\"Atan2\":\"bucle_math_atan2\",\"CastFloat\":\"buchar_cast_to_f64\",\"CastInt\":\"buchar_cast_to_i64\",\"CastStrBool\":\"buchar_cast_bool_to_str\",\"CastStrF64\":\"buchar_cast_f64_to_str\",\"CastStrI64\":\"buchar_cast_i64_to_str\",\"Ceil\":\"bucle_math_ceil\",\"Cos\":\"bucle_math_cos\",\"CycleCount\":\"bucle_time_cycles\",\"Exp\":\"bucle_math_exp\",\"Expm1\":\"bucle_math_expm1\",\"Floor\":\"bucle_math_floor\",\"FlushOutput\":\"bucle_stdout_flush\",\"Input\":\"buchar_input\",\"Length\":\"buchar_string_length\",\"Ln\":\"bucle_math_log\",\"Log10\":\"bucle_math_log10\",\"Log1p\":\"bucle_math_log1p\",\"Log2\":\"bucle_math_log2\",\"Max\":\"bucle_math_fmax\",\"MaxInt\":\"buchar_max_i64\",\"Min\":\"bucle_math_fmin\",\"MinInt\":\"buchar_min_i64\",\"MonotonicSeconds\":\"bucle_time_monotonic_seconds\",\"Print\":\"buchar_print_i64\",\"PrintBigIntNoEol\":\"buchar_bigint_print_noeol\",\"PrintBool\":\"buchar_print_bool\",\"PrintBoolNoEol\":\"buchar_print_bool_noeol\",\"PrintCharNoEol\":\"write_char_i64\",\"PrintComplexNoEol\":\"buchar_print_complex_noeol\",\"PrintF64\":\"buchar_print_f64\",\"PrintF64NoEol\":\"buchar_print_f64_noeol\",\"PrintNewline\":\"write_newline\",\"PrintNoEol\":\"buchar_print_i64_noeol\",\"PrintQuantity\":\"buchar_print_quantity\",\"PrintQuantityNoEol\":\"buchar_print_quantity_noeol\",\"PrintSep\":\"buchar_print_sep\",\"PrintString\":\"buchar_print_string\",\"PrintStringNoEol\":\"buchar_print_string_noeol\",\"PrintTaggedUnionNoEol\":\"buchar_variant_print_noeol\",\"ProcessCapture\":\"bucle_proc_capture\",\"ProcessRun\":\"bucle_proc_run\",\"Round\":\"buchar_round_to_i64\",\"Sin\":\"bucle_math_sin\",\"Sqrt\":\"bucle_math_sqrt\",\"Tan\":\"bucle_math_tan\",\"Trunc\":\"buchar_trunc_to_i64\",\"UnixMilliseconds\":\"bucle_time_unix_ms\"},\"calleeField\":\"CALLEE\",\"pureFns\":[\"bucle_math_sin\",\"bucle_math_cos\",\"bucle_math_tan\",\"bucle_math_asin\",\"bucle_math_acos\",\"bucle_math_atan\",\"bucle_math_atan2\",\"bucle_math_exp\",\"bucle_math_log\",\"bucle_math_log2\",\"bucle_math_log10\",\"bucle_math_expm1\",\"bucle_math_log1p\",\"bucle_math_sqrt\",\"bucle_math_abs_f64\",\"buchar_min_i64\",\"buchar_max_i64\",\"bucle_math_fmin\",\"bucle_math_fmax\",\"bucle_math_floor\",\"bucle_math_ceil\"]}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["CallASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "emit_const_char";
      step.args = ::nlohmann::json::parse("{\"escapes\":\"protect\",\"value\":{\"kind\":\"scalar_field\",\"name\":\"text\"}}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["CharLiteralASTNode"] = std::move(hook);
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
    package.nodeHooks["ConversionRuleASTNode"] = std::move(hook);
  }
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
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["DimDeclASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_dynarray_construct";
      step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGS\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["DynArrayConstructorASTNode"] = std::move(hook);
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
    package.nodeHooks["EnumTypeASTNode"] = std::move(hook);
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
    package.nodeHooks["EnumValueASTNode"] = std::move(hook);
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
    package.nodeHooks["ExpressionDeclASTNode"] = std::move(hook);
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
    package.nodeHooks["FieldDeclASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_for_in";
      step.args = ::nlohmann::json::parse("{\"bodyField\":\"BODY\",\"rangeField\":\"RANGE\",\"varField\":\"NAME\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ForASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_grouped_value_decl";
      step.args = ::nlohmann::json::parse("{\"namesField\":\"NAMES\",\"typeField\":\"TYPE\",\"valuesField\":\"VALUES\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["GroupedValueDeclASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_identifier";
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
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_list_construct";
      step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGS\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ListConstructorASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ListTypeASTNode"] = std::move(hook);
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
    package.nodeHooks["LoopControlASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_match";
      step.args = ::nlohmann::json::parse("{\"caseItemsField\":\"ITEMS\",\"otherwiseField\":\"OTHERWISE\",\"selectorsField\":\"SELECTORS\",\"statementField\":\"BODY\",\"valueField\":\"VALUE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["MatchASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_member_expr";
      step.args = ::nlohmann::json::parse("{\"builtinFns\":{\"AbsReal\":\"bucle_math_abs_f64\",\"Acos\":\"bucle_math_acos\",\"Asin\":\"bucle_math_asin\",\"Atan\":\"bucle_math_atan\",\"Atan2\":\"bucle_math_atan2\",\"Ceil\":\"bucle_math_ceil\",\"Cos\":\"bucle_math_cos\",\"Exp\":\"bucle_math_exp\",\"Expm1\":\"bucle_math_expm1\",\"Floor\":\"bucle_math_floor\",\"Ln\":\"bucle_math_log\",\"Log10\":\"bucle_math_log10\",\"Log1p\":\"bucle_math_log1p\",\"Log2\":\"bucle_math_log2\",\"Max\":\"bucle_math_fmax\",\"Min\":\"bucle_math_fmin\",\"Sin\":\"bucle_math_sin\",\"Sqrt\":\"bucle_math_sqrt\",\"Tan\":\"bucle_math_tan\"},\"memberField\":\"member_name\",\"objectField\":\"OBJECT\",\"pureFns\":[\"bucle_math_sin\",\"bucle_math_cos\",\"bucle_math_tan\",\"bucle_math_asin\",\"bucle_math_acos\",\"bucle_math_atan\",\"bucle_math_atan2\",\"bucle_math_exp\",\"bucle_math_log\",\"bucle_math_log2\",\"bucle_math_log10\",\"bucle_math_expm1\",\"bucle_math_log1p\",\"bucle_math_sqrt\",\"bucle_math_abs_f64\",\"bucle_math_fmin\",\"bucle_math_fmax\",\"bucle_math_floor\",\"bucle_math_ceil\"]}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["MemberExprASTNode"] = std::move(hook);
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
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["PrefixDeclASTNode"] = std::move(hook);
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
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["QuantityArrayTypeASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_rebase";
      step.args = ::nlohmann::json::parse("{\"bodyField\":\"BODY\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["RebaseDeclASTNode"] = std::move(hook);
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
    package.nodeHooks["RecordTypeBodyASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_ref_expr";
      step.args = ::nlohmann::json::parse("{\"operandField\":\"OPERAND\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["RefExprASTNode"] = std::move(hook);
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
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["RulesDeclASTNode"] = std::move(hook);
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
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_set_construct";
      step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGS\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["SetConstructorASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["SetTypeASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_show";
      step.args = ::nlohmann::json::parse("{\"bodyField\":\"BODY\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ShowDeclASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_sparsematrix_construct";
      step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGS\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["SparseMatrixConstructorASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["StaticArrayTypeASTNode"] = std::move(hook);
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
      step.args = ::nlohmann::json::parse("{\"arcOwned\":true,\"stringFromLiteralFn\":\"buchar_string_from_literal\",\"value\":{\"kind\":\"scalar_field\",\"name\":\"text\"}}");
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
      step.op = "buchar_lower_string_slice";
      step.args = ::nlohmann::json::parse("{\"sourceField\":\"SOURCE\",\"specsField\":\"SPECS\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["StringSliceASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_subscript";
      step.args = ::nlohmann::json::parse("{\"indexField\":\"INDICES\",\"objectField\":\"OBJECT\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["SubscriptASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_tuple_literal";
      step.args = ::nlohmann::json::parse("{\"elemsField\":\"ELEMENTS\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["TupleLiteralASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["TupleTypeASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_tuple_unpack";
      step.args = ::nlohmann::json::parse("{\"targetsField\":\"TARGETS\",\"valueField\":\"VALUE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["TupleUnpackASTNode"] = std::move(hook);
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
    package.nodeHooks["TypeDeclASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_unary_op";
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
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["UsesDeclarationASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_using";
      step.args = ::nlohmann::json::parse("{\"bodyField\":\"BODY\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["UsingDeclASTNode"] = std::move(hook);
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
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_tagged_union_as";
      step.args = ::nlohmann::json::parse("{\"typeErrorFn\":\"buchar_variant_type_error\",\"valueField\":\"VALUE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["VariantAsASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "lower_tagged_union_is";
      step.args = ::nlohmann::json::parse("{\"valueField\":\"VALUE\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["VariantIsASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_view_construct";
      step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGS\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ViewConstructorASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "expr";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_noop";
      step.args = ::nlohmann::json::parse("{}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["ViewTypeASTNode"] = std::move(hook);
  }
  {
    ::bucle::lower::LoweringNodeHook hook;
    hook.mode = "stmt";
    hook.hook = "";
    {
      ::bucle::lower::LoweringInstruction step;
      step.op = "buchar_lower_while";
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
      step.op = "buchar_lower_with";
      step.args = ::nlohmann::json::parse("{\"bindingsField\":\"BINDINGS\",\"bodyField\":\"BODY\"}");
      hook.steps.push_back(std::move(step));
    }
    package.nodeHooks["WithASTNode"] = std::move(hook);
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
