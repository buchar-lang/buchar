// =============================================
// File: languages\buchar\sem\src\package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/sem/package.hpp>

#include <utility>

#include <nlohmann/json.hpp>

namespace bucle::langs::buchar::sem {
namespace {

::bucle::sem::SemanticPackage build_package() {
  ::bucle::sem::SemanticPackage package;
  package.language = "buchar";
  package.contractVersion = 1;
  package.cppNamespace = "bucle::langs::buchar::sem";
  package.generatedOutRoot = "out/generated/languages/buchar/sem";
  package.namePolicy.caseSensitive = true;
  package.namePolicy.canonicalization = "ascii";
  package.builtinTypes = {"error", "void", "bool", "tuple", "int", "int8", "int16", "int32", "int64", "uint8", "uint16", "uint32", "uint64", "float", "complex", "bigint", "string", "char"};
  package.tables = ::nlohmann::json::parse("{\"binaryOperatorTyping\":[{\"lhsType\":\"scalar\",\"operator\":\"+\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"scalar\",\"operator\":\"-\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"scalar\",\"operator\":\"*\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"scalar\",\"operator\":\"/\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"numeric\",\"operator\":\"//\",\"resultType\":\"int\",\"rhsType\":\"numeric\"},{\"lhsType\":\"integer\",\"operator\":\"%\",\"resultType\":\"int\",\"rhsType\":\"integer\"},{\"lhsType\":\"scalar\",\"operator\":\"^\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"bool\",\"operator\":\"and\",\"resultType\":\"bool\",\"rhsType\":\"bool\"},{\"lhsType\":\"bool\",\"operator\":\"or\",\"resultType\":\"bool\",\"rhsType\":\"bool\"},{\"lhsType\":\"bool\",\"operator\":\"xor\",\"resultType\":\"bool\",\"rhsType\":\"bool\"},{\"lhsType\":\"bool\",\"operator\":\"nand\",\"resultType\":\"bool\",\"rhsType\":\"bool\"},{\"lhsType\":\"integer\",\"operator\":\"and\",\"resultType\":\"join\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"or\",\"resultType\":\"join\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"xor\",\"resultType\":\"join\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"nand\",\"resultType\":\"join\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"shl\",\"resultType\":\"lhs\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"<<\",\"resultType\":\"lhs\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"shr\",\"resultType\":\"lhs\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\">>\",\"resultType\":\"lhs\",\"rhsType\":\"integer\"},{\"lhsType\":\"scalar\",\"operator\":\"==\",\"resultType\":\"bool\",\"rhsType\":\"scalar\"},{\"lhsType\":\"scalar\",\"operator\":\"!=\",\"resultType\":\"bool\",\"rhsType\":\"scalar\"},{\"lhsType\":\"numeric\",\"operator\":\"<\",\"resultType\":\"bool\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\">\",\"resultType\":\"bool\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\"<=\",\"resultType\":\"bool\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\">=\",\"resultType\":\"bool\",\"rhsType\":\"numeric\"},{\"lhsType\":\"bool\",\"operator\":\"==\",\"resultType\":\"bool\",\"rhsType\":\"bool\"},{\"lhsType\":\"bool\",\"operator\":\"!=\",\"resultType\":\"bool\",\"rhsType\":\"bool\"},{\"lhsType\":\"string\",\"operator\":\"+\",\"resultType\":\"string\",\"rhsType\":\"string\"},{\"lhsType\":\"string\",\"operator\":\"==\",\"resultType\":\"bool\",\"rhsType\":\"string\"},{\"lhsType\":\"string\",\"operator\":\"!=\",\"resultType\":\"bool\",\"rhsType\":\"string\"},{\"lhsType\":\"char\",\"operator\":\"==\",\"resultType\":\"bool\",\"rhsType\":\"char\"},{\"lhsType\":\"char\",\"operator\":\"!=\",\"resultType\":\"bool\",\"rhsType\":\"char\"},{\"lhsType\":\"char\",\"operator\":\"<\",\"resultType\":\"bool\",\"rhsType\":\"char\"},{\"lhsType\":\"char\",\"operator\":\">\",\"resultType\":\"bool\",\"rhsType\":\"char\"},{\"lhsType\":\"char\",\"operator\":\"<=\",\"resultType\":\"bool\",\"rhsType\":\"char\"},{\"lhsType\":\"char\",\"operator\":\">=\",\"resultType\":\"bool\",\"rhsType\":\"char\"},{\"lhsType\":\"string\",\"operator\":\"+\",\"resultType\":\"string\",\"rhsType\":\"char\"},{\"lhsType\":\"char\",\"operator\":\"+\",\"resultType\":\"string\",\"rhsType\":\"string\"},{\"lhsType\":\"bigint\",\"operator\":\"+\",\"resultType\":\"bigint\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"+\",\"resultType\":\"bigint\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"-\",\"resultType\":\"bigint\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"-\",\"resultType\":\"bigint\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"*\",\"resultType\":\"bigint\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"*\",\"resultType\":\"bigint\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"//\",\"resultType\":\"bigint\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"//\",\"resultType\":\"bigint\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"%\",\"resultType\":\"bigint\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"%\",\"resultType\":\"bigint\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"^\",\"resultType\":\"bigint\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"^\",\"resultType\":\"bigint\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"==\",\"resultType\":\"bool\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"==\",\"resultType\":\"bool\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"!=\",\"resultType\":\"bool\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"!=\",\"resultType\":\"bool\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"<\",\"resultType\":\"bool\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"<\",\"resultType\":\"bool\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\">\",\"resultType\":\"bool\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\">\",\"resultType\":\"bool\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"<=\",\"resultType\":\"bool\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"<=\",\"resultType\":\"bool\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\">=\",\"resultType\":\"bool\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\">=\",\"resultType\":\"bool\",\"rhsType\":\"bigint\"}],\"builtinReturnTypes\":{\"Abs\":\"arg0\",\"AbsInto\":\"void\",\"AbsSquared\":\"float\",\"Acos\":\"float\",\"AcosInto\":\"void\",\"Argument\":\"float\",\"ArgumentCount\":\"int\",\"ArgumentString\":\"string\",\"Asin\":\"float\",\"AsinInto\":\"void\",\"Atan\":\"float\",\"Atan2\":\"float\",\"AtanInto\":\"void\",\"AxpbyInto\":\"void\",\"Axpy\":\"void\",\"CastBigInt\":\"bigint\",\"CastBool\":\"bool\",\"CastFloat\":\"float\",\"CastInt\":\"int\",\"CastStr\":\"string\",\"Ceil\":\"float\",\"CeilInto\":\"void\",\"Chr\":\"char\",\"Concat\":\"string\",\"Conjugate\":\"complex\",\"Copy\":\"string\",\"CopyInto\":\"void\",\"Cos\":\"float\",\"CosInto\":\"void\",\"CycleCount\":\"int\",\"Delete\":\"void\",\"DivideInto\":\"void\",\"Euler\":\"float\",\"Exp\":\"float\",\"ExpInto\":\"void\",\"Expm1\":\"float\",\"Expm1Into\":\"void\",\"FillInto\":\"void\",\"Floor\":\"float\",\"FloorInto\":\"void\",\"FlushOutput\":\"void\",\"HadamardInto\":\"void\",\"ImagPart\":\"float\",\"ImaginaryUnit\":\"complex\",\"Input\":\"string\",\"Insert\":\"void\",\"Length\":\"int\",\"Ln\":\"float\",\"LnInto\":\"void\",\"Log10\":\"float\",\"Log10Into\":\"void\",\"Log1p\":\"float\",\"Log1pInto\":\"void\",\"Log2\":\"float\",\"MakeComplex\":\"complex\",\"Max\":\"arg0\",\"Min\":\"arg0\",\"MonotonicSeconds\":\"float\",\"Ord\":\"int\",\"Pi\":\"float\",\"Pos\":\"int\",\"Pred\":\"arg0\",\"Print\":\"void\",\"ProcessRun\":\"int\",\"RealPart\":\"float\",\"Round\":\"int\",\"ScaleInto\":\"void\",\"Sin\":\"float\",\"SinInto\":\"void\",\"SpmvInto\":\"void\",\"SpmvTransposeInto\":\"void\",\"Sqrt\":\"float\",\"SqrtInto\":\"void\",\"Succ\":\"arg0\",\"Swap\":\"void\",\"Tan\":\"float\",\"TanInto\":\"void\",\"Trunc\":\"int\",\"UnixMilliseconds\":\"int\",\"Write\":\"void\"},\"builtins\":{\"abs\":\"Abs\",\"abs2\":\"AbsSquared\",\"abs_into\":\"AbsInto\",\"acos\":\"Acos\",\"acos_into\":\"AcosInto\",\"adjoint\":\"Adjoint\",\"arg\":\"Argument\",\"argc\":\"ArgumentCount\",\"argv\":\"ArgumentString\",\"asin\":\"Asin\",\"asin_into\":\"AsinInto\",\"atan\":\"Atan\",\"atan2\":\"Atan2\",\"atan_into\":\"AtanInto\",\"axpby_into\":\"AxpbyInto\",\"axpy\":\"Axpy\",\"bigint\":\"CastBigInt\",\"binreader\":\"BinReader\",\"binwriter\":\"BinWriter\",\"bool\":\"CastBool\",\"ceil\":\"Ceil\",\"ceil_into\":\"CeilInto\",\"chr\":\"Chr\",\"complex\":\"MakeComplex\",\"concat\":\"Concat\",\"conj\":\"Conjugate\",\"copy\":\"Copy\",\"copy_into\":\"CopyInto\",\"cos\":\"Cos\",\"cos_into\":\"CosInto\",\"cycles\":\"CycleCount\",\"delete\":\"Delete\",\"direct_analyze_into\":\"DirectAnalyzeInto\",\"direct_factor_into\":\"DirectFactorInto\",\"direct_release\":\"DirectRelease\",\"direct_solve_into\":\"DirectSolveInto\",\"divide_into\":\"DivideInto\",\"dot\":\"Dot\",\"exists\":\"FileExists\",\"exp\":\"Exp\",\"exp_into\":\"ExpInto\",\"expm1\":\"Expm1\",\"expm1_into\":\"Expm1Into\",\"fill_into\":\"FillInto\",\"float\":\"CastFloat\",\"floor\":\"Floor\",\"floor_into\":\"FloorInto\",\"flush\":\"FlushOutput\",\"getenv\":\"EnvironmentGet\",\"hadamard\":\"Hadamard\",\"hadamard_into\":\"HadamardInto\",\"ic0_apply_into\":\"Ic0ApplyInto\",\"ic0_into\":\"Ic0Into\",\"ilu0_apply_into\":\"Ilu0ApplyInto\",\"ilu0_into\":\"Ilu0Into\",\"imag\":\"ImagPart\",\"input\":\"Input\",\"insert\":\"Insert\",\"int\":\"CastInt\",\"int16\":\"CastInt\",\"int32\":\"CastInt\",\"int64\":\"CastInt\",\"int8\":\"CastInt\",\"inverse_permutation\":\"InversePermutation\",\"isdir\":\"DirectoryTest\",\"isfile\":\"FileTest\",\"len\":\"Length\",\"listdir\":\"DirectoryList\",\"listen\":\"NetListen\",\"ln\":\"Ln\",\"ln_into\":\"LnInto\",\"loadbin\":\"LoadBin\",\"loadtxt\":\"LoadTxt\",\"local_time\":\"LocalTime\",\"log10\":\"Log10\",\"log10_into\":\"Log10Into\",\"log1p\":\"Log1p\",\"log1p_into\":\"Log1pInto\",\"log2\":\"Log2\",\"max\":\"Max\",\"maximum\":\"Maximum\",\"min\":\"Min\",\"minimum\":\"Minimum\",\"mkdir\":\"DirectoryMake\",\"mkpath\":\"DirectoryMakePath\",\"norm\":\"Norm\",\"now\":\"MonotonicSeconds\",\"open\":\"FileOpen\",\"ord\":\"Ord\",\"outer\":\"Outer\",\"permute_columns\":\"PermuteColumns\",\"permute_rows\":\"PermuteRows\",\"pos\":\"Pos\",\"pred\":\"Pred\",\"print\":\"Print\",\"real\":\"RealPart\",\"remove\":\"FileRemove\",\"rename\":\"FileRename\",\"round\":\"Round\",\"run\":\"ProcessRun\",\"run_process\":\"ProcessCapture\",\"savebin\":\"SaveBin\",\"savetxt\":\"SaveTxt\",\"scale_columns\":\"ScaleColumns\",\"scale_into\":\"ScaleInto\",\"scale_rows\":\"ScaleRows\",\"sha256\":\"Sha256\",\"sha256_file\":\"Sha256File\",\"sin\":\"Sin\",\"sin_into\":\"SinInto\",\"spmv_into\":\"SpmvInto\",\"spmv_transpose_into\":\"SpmvTransposeInto\",\"sptrsv_diagonal_into\":\"SptrsvDiagonalInto\",\"sptrsv_diagonal_transpose_into\":\"SptrsvDiagonalTransposeInto\",\"sptrsv_lower_into\":\"SptrsvLowerInto\",\"sptrsv_lower_transpose_into\":\"SptrsvLowerTransposeInto\",\"sptrsv_unit_lower_into\":\"SptrsvUnitLowerInto\",\"sptrsv_unit_lower_transpose_into\":\"SptrsvUnitLowerTransposeInto\",\"sptrsv_upper_into\":\"SptrsvUpperInto\",\"sptrsv_upper_transpose_into\":\"SptrsvUpperTransposeInto\",\"sqrt\":\"Sqrt\",\"sqrt_into\":\"SqrtInto\",\"str\":\"CastStr\",\"succ\":\"Succ\",\"sum\":\"Sum\",\"swap\":\"Swap\",\"tan\":\"Tan\",\"tan_into\":\"TanInto\",\"textreader\":\"TextReader\",\"textwriter\":\"TextWriter\",\"transpose\":\"Transpose\",\"trunc\":\"Trunc\",\"uint16\":\"CastInt\",\"uint32\":\"CastInt\",\"uint64\":\"CastInt\",\"uint8\":\"CastInt\",\"unix_ms\":\"UnixMilliseconds\",\"write\":\"Write\"},\"declarationRoles\":[\"let_name\",\"var_name\",\"def_name\",\"param_name\",\"for_name\",\"tuple_target_decl\",\"func_callee\",\"variable_operand_rhs\"],\"integerTypes\":[\"int\",\"int8\",\"int16\",\"int32\",\"int64\",\"uint8\",\"uint16\",\"uint32\",\"uint64\"],\"unaryOperatorTyping\":[{\"operandType\":\"scalar\",\"operator\":\"-\",\"resultType\":\"join\"},{\"operandType\":\"scalar\",\"operator\":\"+\",\"resultType\":\"join\"},{\"operandType\":\"bool\",\"operator\":\"not\",\"resultType\":\"bool\"},{\"operandType\":\"integer\",\"operator\":\"not\",\"resultType\":\"join\"},{\"operandType\":\"bigint\",\"operator\":\"-\",\"resultType\":\"bigint\"},{\"operandType\":\"bigint\",\"operator\":\"+\",\"resultType\":\"bigint\"}],\"valueBuiltins\":{\"I\":\"ImaginaryUnit\",\"e\":\"Euler\",\"pi\":\"Pi\"}}");
  package.hooks = ::nlohmann::json::parse("{}");
  package.raw = ::nlohmann::json::parse("{\"builtinTypes\":[\"error\",\"void\",\"bool\",\"tuple\",\"int\",\"int8\",\"int16\",\"int32\",\"int64\",\"uint8\",\"uint16\",\"uint32\",\"uint64\",\"float\",\"complex\",\"bigint\",\"string\",\"char\"],\"contractVersion\":1,\"cppNamespace\":\"bucle::langs::buchar::sem\",\"extensions\":{\"bridgePasses\":[{\"name\":\"block-integrity\",\"phase\":\"pre-package\"},{\"name\":\"resolve-uses\",\"phase\":\"pre-package\",\"preserveContextFields\":[\"scopes\",\"symbols\",\"unitScopes\",\"unitFilePaths\",\"unitInitNames\",\"unitFinalNames\",\"unitInitSet\",\"unitFinalSet\",\"dimSystems\",\"dimNamespaces\",\"dimPrefixes\",\"conversionRules\"]},{\"name\":\"symbolic-eliminate\",\"phase\":\"pre-package\"},{\"name\":\"symbolic-render\",\"phase\":\"post-package\"}],\"hookHeader\":\"bucle/langs/buchar/sem/json_hooks.hpp\",\"hookRegistrar\":\"registerBucharSemExtensions\"},\"generatedOutRoot\":\"out/generated/languages/buchar/sem\",\"hooks\":{},\"language\":\"buchar\",\"namePolicy\":{\"canonicalization\":\"ascii\",\"caseSensitive\":true,\"literalIntTypeName\":\"int\",\"literalRealTypeName\":\"float\"},\"passes\":[{\"kind\":\"scope\",\"name\":\"build_scopes\",\"reads\":[],\"requires\":[],\"rules\":[{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ProgramASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"program_global_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"literal\",\"value\":null},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Global\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DefFunctionDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"def_function_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Routine\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ExpressionDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"expr_decl_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Block\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"IfASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"if_block_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Block\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"},{\"args\":{\"childField\":{\"kind\":\"literal\",\"value\":\"THEN_BODY\"}},\"op\":\"create_child_block_scope\"},{\"args\":{\"childField\":{\"kind\":\"literal\",\"value\":\"ELSE_BODY\"}},\"op\":\"create_child_block_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"WhileASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"while_block_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Block\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"UsingDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"using_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Using\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"RebaseDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"rebase_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Rebase\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ShowDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"show_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Show\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"MatchASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"match_block_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Block\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"},{\"args\":{\"childField\":{\"kind\":\"literal\",\"value\":\"OTHERWISE\"}},\"op\":\"create_child_block_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"TypeCaseItemASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"match_type_case_block_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Block\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"CaseItemASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"match_case_block_scope\",\"steps\":[{\"args\":{\"childField\":{\"kind\":\"literal\",\"value\":\"BODY\"}},\"op\":\"create_child_block_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ForASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"for_block_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Block\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"WithASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"with_block_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Block\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]}],\"traversal\":{\"order\":\"preorder\",\"roots\":[{\"kind\":\"root\"}],\"strategy\":\"walk\"},\"writes\":[\"owningScope\"]},{\"kind\":\"declaration\",\"name\":\"collect_decls\",\"reads\":[\"owningScope\"],\"requires\":[\"build_scopes\"],\"rules\":[{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ProgramASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_io_names\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_declare_io_names\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_declare_net_names\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_declare_proc_names\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_declare_direct_names\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"LetValueDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_let_value\",\"steps\":[{\"args\":{\"mutable\":{\"kind\":\"literal\",\"value\":false},\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"enclosingScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Let\"}},\"op\":\"declare_symbol\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"VarValueDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_var_value\",\"steps\":[{\"args\":{\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"enclosingScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Variable\"}},\"op\":\"declare_symbol\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"GroupedValueDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_grouped_value\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_declare_grouped_value\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"TypeDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_type_decl\",\"steps\":[{\"args\":{\"mutable\":{\"kind\":\"literal\",\"value\":false},\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"enclosingScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"TypeName\"}},\"op\":\"declare_symbol\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"EnumTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_enum_values\",\"steps\":[{\"args\":{\"valuesField\":\"VALUES\"},\"op\":\"declare_enum_values\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DefFunctionDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_def_function\",\"steps\":[{\"args\":{\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"enclosingScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Function\"}},\"op\":\"declare_symbol\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DefParamASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_def_params\",\"steps\":[{\"args\":{\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Parameter\"}},\"op\":\"declare_symbol\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ExpressionDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_let_symbolic\",\"steps\":[{\"args\":{\"mutable\":{\"kind\":\"literal\",\"value\":false},\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"enclosingScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Let\"}},\"op\":\"declare_symbol\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"FormalParamASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_formal_param\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_declare_formal_param\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"BasedimDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_basedim\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_declare_basedim\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DimDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_dim\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_declare_dim\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"UnitDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_unit\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_declare_unit\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"TupleUnpackASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_tuple_unpack\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_declare_tuple_unpack\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"PrefixDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_prefix\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_declare_prefix\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"UsingDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_using_context\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_declare_using_context\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"RulesDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_rules_block\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_declare_rules\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"RebaseDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_rebase_block\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_declare_rebase\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ShowDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_show_block\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_declare_show\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"TypeCaseItemASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_type_case_binding\",\"steps\":[{\"args\":{\"mutable\":{\"kind\":\"literal\",\"value\":false},\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Let\"}},\"op\":\"declare_symbol\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ForASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_for_var\",\"steps\":[{\"args\":{\"mutable\":{\"kind\":\"literal\",\"value\":true},\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Variable\"}},\"op\":\"declare_symbol\"},{\"args\":{\"fn\":\"hook_buchar_declare_for_var_int_type\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_declare_for_indices\"},\"op\":\"hook_call\"}]}],\"traversal\":{\"order\":\"preorder\",\"roots\":[{\"kind\":\"root\"}],\"strategy\":\"walk\"},\"writes\":[\"declaredSymbol\",\"resolvedSymbol\"]},{\"kind\":\"binding\",\"name\":\"validate_reserved_names\",\"reads\":[],\"requires\":[\"collect_decls\"],\"rules\":[{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ProgramASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"check_reserved_names\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_validate_reserved_names\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_module_aliases\"},\"op\":\"hook_call\"}]}],\"traversal\":{\"order\":\"preorder\",\"roots\":[{\"kind\":\"root\"}],\"strategy\":\"walk\"},\"writes\":[]},{\"kind\":\"binding\",\"name\":\"resolve_names\",\"reads\":[\"owningScope\",\"declaredSymbol\",\"resolvedSymbol\"],\"requires\":[\"build_scopes\",\"collect_decls\",\"validate_reserved_names\"],\"rules\":[{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}],\"none\":[{\"args\":{\"role\":\"let_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"var_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"def_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"param_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"for_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"tuple_target_decl\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"module_path\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"field_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"arg_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"fact\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"resolvedSymbol\"}},\"op\":\"if_bound\"}]},\"name\":\"bind_identifier_uses\",\"steps\":[{\"args\":{\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"bind_identifier\"},{\"args\":{\"fn\":\"hook_buchar_resolve_imported_identifier\"},\"op\":\"hook_call\"}]}],\"traversal\":{\"order\":\"preorder\",\"roots\":[{\"kind\":\"root\"}],\"strategy\":\"walk\"},\"writes\":[\"resolvedSymbol\"]},{\"kind\":\"binding\",\"name\":\"check_forward_refs\",\"reads\":[\"resolvedSymbol\"],\"requires\":[\"resolve_names\"],\"rules\":[{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ProgramASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"check_variable_forward_refs\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_check_forward_refs\"},\"op\":\"hook_call\"}]}],\"traversal\":{\"order\":\"preorder\",\"roots\":[{\"kind\":\"root\"}],\"strategy\":\"walk\"},\"writes\":[]},{\"kind\":\"binding\",\"name\":\"resolve_builtins\",\"reads\":[\"resolvedSymbol\"],\"requires\":[\"resolve_names\"],\"rules\":[{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"CallASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"bind_builtin_call\",\"steps\":[{\"args\":{\"builtinTable\":{\"kind\":\"table\",\"name\":\"builtins\"},\"callee\":{\"kind\":\"field\",\"name\":\"CALLEE\"},\"onlyIfNoResolvedSymbol\":{\"kind\":\"literal\",\"value\":true}},\"op\":\"bind_builtin\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}],\"none\":[{\"args\":{\"role\":\"let_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"var_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"def_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"param_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"for_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"tuple_target_decl\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"module_path\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"field_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"arg_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"fact\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"resolvedCall\"}},\"op\":\"if_bound\"},{\"args\":{\"fact\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"resolvedSymbol\"}},\"op\":\"if_bound\"}]},\"name\":\"bind_value_builtin_identifier\",\"steps\":[{\"args\":{\"table\":\"valueBuiltins\"},\"op\":\"bind_builtin_identifier\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"CallASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"validate_call\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_validate_call\"},\"op\":\"hook_call\"}]}],\"traversal\":{\"order\":\"preorder\",\"roots\":[{\"kind\":\"root\"}],\"strategy\":\"walk\"},\"writes\":[\"resolvedCall\",\"resolvedSymbol\"]},{\"kind\":\"typing\",\"name\":\"resolve_types\",\"reads\":[\"resolvedSymbol\",\"resolvedCall\"],\"requires\":[\"collect_decls\",\"resolve_names\",\"resolve_builtins\"],\"rules\":[{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"LetValueDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"let_value_decl_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_propagate_name_type\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_apply_source_unit\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_typed_decl_type_is_dim\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_static_array_decl\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_propagate_let_const_value\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"VarValueDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"var_value_decl_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_propagate_name_type\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_apply_source_unit\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_typed_decl_type_is_dim\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_static_array_decl\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"GroupedValueDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"grouped_value_decl_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_grouped_value_types\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_typed_decl_type_is_dim\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DefParamASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"def_param_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_propagate_name_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DefFunctionDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"def_function_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_def_fn_type\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DefTypeSpecASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"def_type_spec_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_def_type_spec\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"EnumTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"enum_type_resolve\",\"steps\":[{\"args\":{\"valuesField\":\"VALUES\"},\"op\":\"resolve_enum_type_spec\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"TypeDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"type_decl_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_type_decl\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ForASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"for_var_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_set_for_var_int_type\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_for_indices\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_check_foreach_structural_mutation\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"QuantityArrayTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"quantity_array_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_quantity_array_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"StaticArrayTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"static_array_type_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_static_array_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DynArrayTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"dynarray_type_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_dynarray_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ViewTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"view_type_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_view_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"SparseArrayTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"sparsearray_type_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_sparsearray_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"SparseMatrixTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"sparsematrix_type_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_sparsematrix_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ViewConstructorASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"view_ctor_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_view_ctor\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"CharLiteralASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"char_literal_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_char_literal\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"StringSliceASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"string_slice_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_string_slice\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"RefTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"ref_type_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_ref_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"RefExprASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"ref_expr_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_ref_expr\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ListTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"list_type_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_list_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ListConstructorASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"list_constructor_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_list_constructor\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"SetTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"set_type_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_set_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"SetConstructorASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"set_constructor_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_set_constructor\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"AssocTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"assoc_type_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_assoc_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"AssocConstructorASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"assoc_constructor_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_assoc_constructor\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ArrayTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"bare_array_type_reject\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_reject_bare_array\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ArrayConstructorASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"array_constructor_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_array_constructor\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DynArrayConstructorASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"dynarray_constructor_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_dynarray_constructor\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"SparseMatrixConstructorASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"sparsematrix_constructor_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_sparsematrix_constructor\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"FixedStringTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"fixed_string_type_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_fixed_string_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"TupleTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"tuple_type_resolve\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_tuple_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"TupleLiteralASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"tuple_literal_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_tuple_literal_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"TupleUnpackASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"tuple_unpack_types\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_tuple_unpack_types\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"PrimitiveTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"primitive_type_node\",\"steps\":[{\"args\":{\"field\":\"name\"},\"op\":\"set_type_from_scalar_field\"},{\"args\":{\"fn\":\"hook_buchar_resolve_variant_type\"},\"op\":\"hook_call\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"VariantIsASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"variant_is_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_variant_is\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"VariantAsASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"variant_as_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_variant_as\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"TypeCaseItemASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"variant_type_case\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_variant_type_case\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"MatchASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"variant_match_contract\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_validate_variant_match\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"NumberLiteralASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"number_literal\",\"steps\":[{\"args\":{\"valueField\":\"value\"},\"op\":\"infer_number_type_and_const\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"BoolLiteralASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"bool_literal\",\"steps\":[{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"builtinType\",\"name\":\"bool\"}},\"op\":\"set_type\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"},{\"args\":{\"constKind\":{\"kind\":\"literal\",\"value\":\"Bool\"},\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"field\",\"name\":\"text\"}},\"op\":\"set_const_literal\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"StringLiteralASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"string_literal\",\"steps\":[{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"builtinType\",\"name\":\"string\"}},\"op\":\"set_type\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"fact\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"resolvedCall\"}},\"op\":\"if_bound\"}]},\"name\":\"identifier_type_from_builtin\",\"steps\":[{\"args\":{\"argumentsField\":\"\",\"table\":\"builtinReturnTypes\"},\"op\":\"set_type_from_builtin_call_table\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}],\"none\":[{\"args\":{\"fact\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"resolvedCall\"}},\"op\":\"if_bound\"}]},\"name\":\"identifier_type_from_symbol\",\"steps\":[{\"args\":{},\"op\":\"set_type_and_category_from_symbol\"},{\"args\":{\"fn\":\"hook_buchar_type_function_name_as_value\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_ref_transparent_deref\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"UnaryOpASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"unary_operator_type\",\"steps\":[{\"args\":{\"operand\":{\"kind\":\"field\",\"name\":\"OPERAND\"},\"operatorField\":{\"kind\":\"field\",\"name\":\"op\"},\"table\":{\"kind\":\"table\",\"name\":\"unaryOperatorTyping\"}},\"op\":\"apply_unary_operator_typing\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"},{\"args\":{\"fn\":\"hook_buchar_integer_unary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_quantity_unary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_operand_type_error\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"BinaryOpASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"binary_operator_type\",\"steps\":[{\"args\":{\"lhs\":{\"kind\":\"field\",\"name\":\"LHS\"},\"operatorField\":{\"kind\":\"field\",\"name\":\"op\"},\"rhs\":{\"kind\":\"field\",\"name\":\"RHS\"},\"table\":{\"kind\":\"table\",\"name\":\"binaryOperatorTyping\"}},\"op\":\"apply_binary_operator_typing\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"},{\"args\":{\"fn\":\"hook_buchar_integer_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_integer_promotion_warn\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_power_exponent\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_quantity_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_linalg_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_string_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_record_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_variant_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_enum_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_complex_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_operand_type_error\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"CallASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"call_type\",\"steps\":[{\"args\":{\"calleeField\":\"CALLEE\"},\"op\":\"set_type_from_callee_return_type\"},{\"args\":{\"fn\":\"hook_buchar_reject_call_before_definition\"},\"op\":\"hook_call\"},{\"args\":{\"argumentsField\":\"ARGS\",\"table\":\"builtinReturnTypes\"},\"op\":\"set_type_from_builtin_call_table\"},{\"args\":{\"fn\":\"hook_buchar_narrow_cast_type\"},\"op\":\"hook_call\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"},{\"args\":{\"fn\":\"hook_buchar_real_literal_call_arguments\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_ref_call_arguments\"},\"op\":\"hook_call\"},{\"args\":{\"allowNumericWidening\":true,\"argumentItemField\":\"VALUE\",\"argumentsField\":\"ARGS\",\"calleeField\":\"CALLEE\"},\"op\":\"validate_call_arguments\"},{\"args\":{\"fn\":\"hook_buchar_linalg_call_type\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_direct_call_type\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_swap_call_type\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_resolve_record_construct\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_math_fn_dimensionless_check\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_value_builtin\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_enum_builtin\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_chr_builtin\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_clock_builtin\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_argument_builtin\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_complex_builtin\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_io_call_type\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_net_call_type\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_proc_call_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DimNameASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"dim_name_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_dim_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DimBinaryOpASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"dim_binary_op_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_dim_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DimPowerASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"dim_power_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_dim_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"QuantityTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"quantity_type_node\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_dim_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"PrimitiveTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"primitive_type_as_dim\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_primitive_as_dim\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"FormalParamASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"formal_param_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_propagate_formal_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"MemberExprASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"member_expr_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_io_member_type\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_net_member_type\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_resolve_member_expr_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"SubscriptASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"subscript_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_subscript_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"AssignmentASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"assignment_target_validation\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_validate_assignment_target\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_assignment_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"AugAssignASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"aug_assignment_target_validation\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_validate_assignment_target\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_aug_assign_binary_typing\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_integer_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_integer_promotion_warn\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_quantity_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_linalg_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_string_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_record_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_variant_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_enum_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_complex_binary_op\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_operand_type_error\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_aug_assignment_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"AssignmentASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"show_block_assign_check\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_validate_no_pq_assign_in_show\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"AugAssignASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"show_block_aug_assign_check\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_validate_no_pq_assign_in_show\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ExpressionDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"let_symbolic_decl_check\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_check_let_symbolic_decl\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"SymbolicASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"symbolic_op_check\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_check_symbolic_op\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ReturnASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"return_statement_type_check\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_check_return_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ProgramASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"program_frame_storage_check\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_check_frame_storage\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"CallASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"validate_typed_call\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_validate_typed_call\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_fixed_string_call_arguments\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"any\":[{\"args\":{\"nodeType\":\"CallASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"MemberExprASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"ArrayConstructorASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"DynArrayConstructorASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"ListConstructorASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"SetConstructorASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"AssocConstructorASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"SparseMatrixConstructorASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"ViewConstructorASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"reject_named_argument\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_reject_named_argument\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"any\":[{\"args\":{\"nodeType\":\"LetValueDeclASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"VarValueDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"resolve_symbolic_call\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_resolve_symbolic_call\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"any\":[{\"args\":{\"nodeType\":\"LetValueDeclASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"VarValueDeclASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"GroupedValueDeclASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"TupleUnpackASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"ForASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"quantity_binding_in_using\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_require_quantity_in_using\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"any\":[{\"args\":{\"nodeType\":\"StmtItemASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"SequenceItemASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"check_unused_status\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_check_unused_status\"},\"op\":\"hook_call\"}]}],\"traversal\":{\"deferChildFieldsUntilAfterProcess\":[{\"fields\":[\"WHERE\",\"BODY\"],\"nodeType\":\"ForASTNode\"},{\"fields\":[\"BODY\"],\"nodeType\":\"TypeCaseItemASTNode\"}],\"deferChildFieldsUntilAfterWalk\":[{\"fields\":[\"BODY\"],\"nodeType\":\"DefFunctionDeclASTNode\"}],\"order\":\"postorder\",\"roots\":[{\"kind\":\"root\"}],\"strategy\":\"walk\"},\"writes\":[\"resolvedType\",\"valueCategory\",\"constValue\"]},{\"kind\":\"typing\",\"name\":\"fixup_recursive_call_types\",\"reads\":[\"resolvedSymbol\",\"resolvedType\"],\"requires\":[\"resolve_types\"],\"rules\":[{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"CallASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"fixup_call_return_type\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_fixup_call_return_type\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_call_arguments\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_buchar_validate_print_builtin\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DefFunctionDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"def_function_returns_check\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_check_function_returns\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DefFunctionDeclASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"def_function_frame_storage_check\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_check_frame_storage\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ForASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"foreach_where_bool_check\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_check_where_bool\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"any\":[{\"args\":{\"nodeType\":\"IfASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"WhileASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"condition_bool_check\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_check_condition_bool\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"unknown_identifier_check\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_check_unknown_identifier\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"cross_frame_read_check\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_check_cross_frame_read\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ProgramASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"wide_literal_check\",\"steps\":[{\"args\":{\"fn\":\"hook_buchar_check_wide_literals\"},\"op\":\"hook_call\"}]}],\"traversal\":{\"order\":\"postorder\",\"roots\":[{\"kind\":\"root\"}],\"strategy\":\"walk\"},\"writes\":[\"resolvedType\"]}],\"tables\":{\"binaryOperatorTyping\":[{\"lhsType\":\"scalar\",\"operator\":\"+\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"scalar\",\"operator\":\"-\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"scalar\",\"operator\":\"*\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"scalar\",\"operator\":\"/\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"numeric\",\"operator\":\"//\",\"resultType\":\"int\",\"rhsType\":\"numeric\"},{\"lhsType\":\"integer\",\"operator\":\"%\",\"resultType\":\"int\",\"rhsType\":\"integer\"},{\"lhsType\":\"scalar\",\"operator\":\"^\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"bool\",\"operator\":\"and\",\"resultType\":\"bool\",\"rhsType\":\"bool\"},{\"lhsType\":\"bool\",\"operator\":\"or\",\"resultType\":\"bool\",\"rhsType\":\"bool\"},{\"lhsType\":\"bool\",\"operator\":\"xor\",\"resultType\":\"bool\",\"rhsType\":\"bool\"},{\"lhsType\":\"bool\",\"operator\":\"nand\",\"resultType\":\"bool\",\"rhsType\":\"bool\"},{\"lhsType\":\"integer\",\"operator\":\"and\",\"resultType\":\"join\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"or\",\"resultType\":\"join\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"xor\",\"resultType\":\"join\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"nand\",\"resultType\":\"join\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"shl\",\"resultType\":\"lhs\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"<<\",\"resultType\":\"lhs\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"shr\",\"resultType\":\"lhs\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\">>\",\"resultType\":\"lhs\",\"rhsType\":\"integer\"},{\"lhsType\":\"scalar\",\"operator\":\"==\",\"resultType\":\"bool\",\"rhsType\":\"scalar\"},{\"lhsType\":\"scalar\",\"operator\":\"!=\",\"resultType\":\"bool\",\"rhsType\":\"scalar\"},{\"lhsType\":\"numeric\",\"operator\":\"<\",\"resultType\":\"bool\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\">\",\"resultType\":\"bool\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\"<=\",\"resultType\":\"bool\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\">=\",\"resultType\":\"bool\",\"rhsType\":\"numeric\"},{\"lhsType\":\"bool\",\"operator\":\"==\",\"resultType\":\"bool\",\"rhsType\":\"bool\"},{\"lhsType\":\"bool\",\"operator\":\"!=\",\"resultType\":\"bool\",\"rhsType\":\"bool\"},{\"lhsType\":\"string\",\"operator\":\"+\",\"resultType\":\"string\",\"rhsType\":\"string\"},{\"lhsType\":\"string\",\"operator\":\"==\",\"resultType\":\"bool\",\"rhsType\":\"string\"},{\"lhsType\":\"string\",\"operator\":\"!=\",\"resultType\":\"bool\",\"rhsType\":\"string\"},{\"lhsType\":\"char\",\"operator\":\"==\",\"resultType\":\"bool\",\"rhsType\":\"char\"},{\"lhsType\":\"char\",\"operator\":\"!=\",\"resultType\":\"bool\",\"rhsType\":\"char\"},{\"lhsType\":\"char\",\"operator\":\"<\",\"resultType\":\"bool\",\"rhsType\":\"char\"},{\"lhsType\":\"char\",\"operator\":\">\",\"resultType\":\"bool\",\"rhsType\":\"char\"},{\"lhsType\":\"char\",\"operator\":\"<=\",\"resultType\":\"bool\",\"rhsType\":\"char\"},{\"lhsType\":\"char\",\"operator\":\">=\",\"resultType\":\"bool\",\"rhsType\":\"char\"},{\"lhsType\":\"string\",\"operator\":\"+\",\"resultType\":\"string\",\"rhsType\":\"char\"},{\"lhsType\":\"char\",\"operator\":\"+\",\"resultType\":\"string\",\"rhsType\":\"string\"},{\"lhsType\":\"bigint\",\"operator\":\"+\",\"resultType\":\"bigint\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"+\",\"resultType\":\"bigint\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"-\",\"resultType\":\"bigint\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"-\",\"resultType\":\"bigint\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"*\",\"resultType\":\"bigint\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"*\",\"resultType\":\"bigint\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"//\",\"resultType\":\"bigint\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"//\",\"resultType\":\"bigint\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"%\",\"resultType\":\"bigint\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"%\",\"resultType\":\"bigint\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"^\",\"resultType\":\"bigint\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"^\",\"resultType\":\"bigint\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"==\",\"resultType\":\"bool\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"==\",\"resultType\":\"bool\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"!=\",\"resultType\":\"bool\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"!=\",\"resultType\":\"bool\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"<\",\"resultType\":\"bool\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"<\",\"resultType\":\"bool\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\">\",\"resultType\":\"bool\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\">\",\"resultType\":\"bool\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\"<=\",\"resultType\":\"bool\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\"<=\",\"resultType\":\"bool\",\"rhsType\":\"bigint\"},{\"lhsType\":\"bigint\",\"operator\":\">=\",\"resultType\":\"bool\",\"rhsType\":\"biginteger\"},{\"lhsType\":\"biginteger\",\"operator\":\">=\",\"resultType\":\"bool\",\"rhsType\":\"bigint\"}],\"builtinReturnTypes\":{\"Abs\":\"arg0\",\"AbsInto\":\"void\",\"AbsSquared\":\"float\",\"Acos\":\"float\",\"AcosInto\":\"void\",\"Argument\":\"float\",\"ArgumentCount\":\"int\",\"ArgumentString\":\"string\",\"Asin\":\"float\",\"AsinInto\":\"void\",\"Atan\":\"float\",\"Atan2\":\"float\",\"AtanInto\":\"void\",\"AxpbyInto\":\"void\",\"Axpy\":\"void\",\"CastBigInt\":\"bigint\",\"CastBool\":\"bool\",\"CastFloat\":\"float\",\"CastInt\":\"int\",\"CastStr\":\"string\",\"Ceil\":\"float\",\"CeilInto\":\"void\",\"Chr\":\"char\",\"Concat\":\"string\",\"Conjugate\":\"complex\",\"Copy\":\"string\",\"CopyInto\":\"void\",\"Cos\":\"float\",\"CosInto\":\"void\",\"CycleCount\":\"int\",\"Delete\":\"void\",\"DivideInto\":\"void\",\"Euler\":\"float\",\"Exp\":\"float\",\"ExpInto\":\"void\",\"Expm1\":\"float\",\"Expm1Into\":\"void\",\"FillInto\":\"void\",\"Floor\":\"float\",\"FloorInto\":\"void\",\"FlushOutput\":\"void\",\"HadamardInto\":\"void\",\"ImagPart\":\"float\",\"ImaginaryUnit\":\"complex\",\"Input\":\"string\",\"Insert\":\"void\",\"Length\":\"int\",\"Ln\":\"float\",\"LnInto\":\"void\",\"Log10\":\"float\",\"Log10Into\":\"void\",\"Log1p\":\"float\",\"Log1pInto\":\"void\",\"Log2\":\"float\",\"MakeComplex\":\"complex\",\"Max\":\"arg0\",\"Min\":\"arg0\",\"MonotonicSeconds\":\"float\",\"Ord\":\"int\",\"Pi\":\"float\",\"Pos\":\"int\",\"Pred\":\"arg0\",\"Print\":\"void\",\"ProcessRun\":\"int\",\"RealPart\":\"float\",\"Round\":\"int\",\"ScaleInto\":\"void\",\"Sin\":\"float\",\"SinInto\":\"void\",\"SpmvInto\":\"void\",\"SpmvTransposeInto\":\"void\",\"Sqrt\":\"float\",\"SqrtInto\":\"void\",\"Succ\":\"arg0\",\"Swap\":\"void\",\"Tan\":\"float\",\"TanInto\":\"void\",\"Trunc\":\"int\",\"UnixMilliseconds\":\"int\",\"Write\":\"void\"},\"builtins\":{\"abs\":\"Abs\",\"abs2\":\"AbsSquared\",\"abs_into\":\"AbsInto\",\"acos\":\"Acos\",\"acos_into\":\"AcosInto\",\"adjoint\":\"Adjoint\",\"arg\":\"Argument\",\"argc\":\"ArgumentCount\",\"argv\":\"ArgumentString\",\"asin\":\"Asin\",\"asin_into\":\"AsinInto\",\"atan\":\"Atan\",\"atan2\":\"Atan2\",\"atan_into\":\"AtanInto\",\"axpby_into\":\"AxpbyInto\",\"axpy\":\"Axpy\",\"bigint\":\"CastBigInt\",\"binreader\":\"BinReader\",\"binwriter\":\"BinWriter\",\"bool\":\"CastBool\",\"ceil\":\"Ceil\",\"ceil_into\":\"CeilInto\",\"chr\":\"Chr\",\"complex\":\"MakeComplex\",\"concat\":\"Concat\",\"conj\":\"Conjugate\",\"copy\":\"Copy\",\"copy_into\":\"CopyInto\",\"cos\":\"Cos\",\"cos_into\":\"CosInto\",\"cycles\":\"CycleCount\",\"delete\":\"Delete\",\"direct_analyze_into\":\"DirectAnalyzeInto\",\"direct_factor_into\":\"DirectFactorInto\",\"direct_release\":\"DirectRelease\",\"direct_solve_into\":\"DirectSolveInto\",\"divide_into\":\"DivideInto\",\"dot\":\"Dot\",\"exists\":\"FileExists\",\"exp\":\"Exp\",\"exp_into\":\"ExpInto\",\"expm1\":\"Expm1\",\"expm1_into\":\"Expm1Into\",\"fill_into\":\"FillInto\",\"float\":\"CastFloat\",\"floor\":\"Floor\",\"floor_into\":\"FloorInto\",\"flush\":\"FlushOutput\",\"getenv\":\"EnvironmentGet\",\"hadamard\":\"Hadamard\",\"hadamard_into\":\"HadamardInto\",\"ic0_apply_into\":\"Ic0ApplyInto\",\"ic0_into\":\"Ic0Into\",\"ilu0_apply_into\":\"Ilu0ApplyInto\",\"ilu0_into\":\"Ilu0Into\",\"imag\":\"ImagPart\",\"input\":\"Input\",\"insert\":\"Insert\",\"int\":\"CastInt\",\"int16\":\"CastInt\",\"int32\":\"CastInt\",\"int64\":\"CastInt\",\"int8\":\"CastInt\",\"inverse_permutation\":\"InversePermutation\",\"isdir\":\"DirectoryTest\",\"isfile\":\"FileTest\",\"len\":\"Length\",\"listdir\":\"DirectoryList\",\"listen\":\"NetListen\",\"ln\":\"Ln\",\"ln_into\":\"LnInto\",\"loadbin\":\"LoadBin\",\"loadtxt\":\"LoadTxt\",\"local_time\":\"LocalTime\",\"log10\":\"Log10\",\"log10_into\":\"Log10Into\",\"log1p\":\"Log1p\",\"log1p_into\":\"Log1pInto\",\"log2\":\"Log2\",\"max\":\"Max\",\"maximum\":\"Maximum\",\"min\":\"Min\",\"minimum\":\"Minimum\",\"mkdir\":\"DirectoryMake\",\"mkpath\":\"DirectoryMakePath\",\"norm\":\"Norm\",\"now\":\"MonotonicSeconds\",\"open\":\"FileOpen\",\"ord\":\"Ord\",\"outer\":\"Outer\",\"permute_columns\":\"PermuteColumns\",\"permute_rows\":\"PermuteRows\",\"pos\":\"Pos\",\"pred\":\"Pred\",\"print\":\"Print\",\"real\":\"RealPart\",\"remove\":\"FileRemove\",\"rename\":\"FileRename\",\"round\":\"Round\",\"run\":\"ProcessRun\",\"run_process\":\"ProcessCapture\",\"savebin\":\"SaveBin\",\"savetxt\":\"SaveTxt\",\"scale_columns\":\"ScaleColumns\",\"scale_into\":\"ScaleInto\",\"scale_rows\":\"ScaleRows\",\"sha256\":\"Sha256\",\"sha256_file\":\"Sha256File\",\"sin\":\"Sin\",\"sin_into\":\"SinInto\",\"spmv_into\":\"SpmvInto\",\"spmv_transpose_into\":\"SpmvTransposeInto\",\"sptrsv_diagonal_into\":\"SptrsvDiagonalInto\",\"sptrsv_diagonal_transpose_into\":\"SptrsvDiagonalTransposeInto\",\"sptrsv_lower_into\":\"SptrsvLowerInto\",\"sptrsv_lower_transpose_into\":\"SptrsvLowerTransposeInto\",\"sptrsv_unit_lower_into\":\"SptrsvUnitLowerInto\",\"sptrsv_unit_lower_transpose_into\":\"SptrsvUnitLowerTransposeInto\",\"sptrsv_upper_into\":\"SptrsvUpperInto\",\"sptrsv_upper_transpose_into\":\"SptrsvUpperTransposeInto\",\"sqrt\":\"Sqrt\",\"sqrt_into\":\"SqrtInto\",\"str\":\"CastStr\",\"succ\":\"Succ\",\"sum\":\"Sum\",\"swap\":\"Swap\",\"tan\":\"Tan\",\"tan_into\":\"TanInto\",\"textreader\":\"TextReader\",\"textwriter\":\"TextWriter\",\"transpose\":\"Transpose\",\"trunc\":\"Trunc\",\"uint16\":\"CastInt\",\"uint32\":\"CastInt\",\"uint64\":\"CastInt\",\"uint8\":\"CastInt\",\"unix_ms\":\"UnixMilliseconds\",\"write\":\"Write\"},\"declarationRoles\":[\"let_name\",\"var_name\",\"def_name\",\"param_name\",\"for_name\",\"tuple_target_decl\",\"func_callee\",\"variable_operand_rhs\"],\"integerTypes\":[\"int\",\"int8\",\"int16\",\"int32\",\"int64\",\"uint8\",\"uint16\",\"uint32\",\"uint64\"],\"unaryOperatorTyping\":[{\"operandType\":\"scalar\",\"operator\":\"-\",\"resultType\":\"join\"},{\"operandType\":\"scalar\",\"operator\":\"+\",\"resultType\":\"join\"},{\"operandType\":\"bool\",\"operator\":\"not\",\"resultType\":\"bool\"},{\"operandType\":\"integer\",\"operator\":\"not\",\"resultType\":\"join\"},{\"operandType\":\"bigint\",\"operator\":\"-\",\"resultType\":\"bigint\"},{\"operandType\":\"bigint\",\"operator\":\"+\",\"resultType\":\"bigint\"}],\"valueBuiltins\":{\"I\":\"ImaginaryUnit\",\"e\":\"Euler\",\"pi\":\"Pi\"}}}");

  {
    ::bucle::sem::SemanticPass pass;
    pass.name = "build_scopes";
    pass.kind = "scope";
    pass.requires = {};
    pass.reads = {};
    pass.writes = {"owningScope"};
    pass.traversal.strategy = "walk";
    pass.traversal.order = "preorder";
    pass.traversal.visitChildren = true;
    {
      ::bucle::sem::SemanticOperand operand;
      operand.kind = "root";
      operand.raw = ::nlohmann::json::parse("{\"kind\":\"root\"}");
      pass.traversal.roots.push_back(std::move(operand));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "program_global_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ProgramASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_scope";
        step.args = ::nlohmann::json::parse("{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"literal\",\"value\":null},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Global\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_owning_scope";
        step.args = ::nlohmann::json::parse("{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "def_function_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DefFunctionDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_scope";
        step.args = ::nlohmann::json::parse("{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Routine\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_owning_scope";
        step.args = ::nlohmann::json::parse("{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "expr_decl_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ExpressionDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_scope";
        step.args = ::nlohmann::json::parse("{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Block\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_owning_scope";
        step.args = ::nlohmann::json::parse("{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "if_block_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"IfASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_scope";
        step.args = ::nlohmann::json::parse("{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Block\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_owning_scope";
        step.args = ::nlohmann::json::parse("{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_child_block_scope";
        step.args = ::nlohmann::json::parse("{\"childField\":{\"kind\":\"literal\",\"value\":\"THEN_BODY\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_child_block_scope";
        step.args = ::nlohmann::json::parse("{\"childField\":{\"kind\":\"literal\",\"value\":\"ELSE_BODY\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "while_block_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"WhileASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_scope";
        step.args = ::nlohmann::json::parse("{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Block\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_owning_scope";
        step.args = ::nlohmann::json::parse("{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "using_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"UsingDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_scope";
        step.args = ::nlohmann::json::parse("{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Using\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_owning_scope";
        step.args = ::nlohmann::json::parse("{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "rebase_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"RebaseDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_scope";
        step.args = ::nlohmann::json::parse("{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Rebase\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_owning_scope";
        step.args = ::nlohmann::json::parse("{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "show_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ShowDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_scope";
        step.args = ::nlohmann::json::parse("{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Show\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_owning_scope";
        step.args = ::nlohmann::json::parse("{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "match_block_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"MatchASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_scope";
        step.args = ::nlohmann::json::parse("{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Block\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_owning_scope";
        step.args = ::nlohmann::json::parse("{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_child_block_scope";
        step.args = ::nlohmann::json::parse("{\"childField\":{\"kind\":\"literal\",\"value\":\"OTHERWISE\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "match_type_case_block_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"TypeCaseItemASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_scope";
        step.args = ::nlohmann::json::parse("{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Block\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_owning_scope";
        step.args = ::nlohmann::json::parse("{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "match_case_block_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"CaseItemASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_child_block_scope";
        step.args = ::nlohmann::json::parse("{\"childField\":{\"kind\":\"literal\",\"value\":\"BODY\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "for_block_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ForASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_scope";
        step.args = ::nlohmann::json::parse("{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Block\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_owning_scope";
        step.args = ::nlohmann::json::parse("{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "with_block_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"WithASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_scope";
        step.args = ::nlohmann::json::parse("{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Block\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_owning_scope";
        step.args = ::nlohmann::json::parse("{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    pass.postconditions = ::nlohmann::json::parse("[]");
    package.passes.push_back(std::move(pass));
  }

  {
    ::bucle::sem::SemanticPass pass;
    pass.name = "collect_decls";
    pass.kind = "declaration";
    pass.requires = {"build_scopes"};
    pass.reads = {"owningScope"};
    pass.writes = {"declaredSymbol", "resolvedSymbol"};
    pass.traversal.strategy = "walk";
    pass.traversal.order = "preorder";
    pass.traversal.visitChildren = true;
    {
      ::bucle::sem::SemanticOperand operand;
      operand.kind = "root";
      operand.raw = ::nlohmann::json::parse("{\"kind\":\"root\"}");
      pass.traversal.roots.push_back(std::move(operand));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_io_names";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ProgramASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_io_names\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_net_names\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_proc_names\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_direct_names\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_let_value";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"LetValueDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_symbol";
        step.args = ::nlohmann::json::parse("{\"mutable\":{\"kind\":\"literal\",\"value\":false},\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"enclosingScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Let\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_var_value";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"VarValueDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_symbol";
        step.args = ::nlohmann::json::parse("{\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"enclosingScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Variable\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_grouped_value";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"GroupedValueDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_grouped_value\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_type_decl";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"TypeDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_symbol";
        step.args = ::nlohmann::json::parse("{\"mutable\":{\"kind\":\"literal\",\"value\":false},\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"enclosingScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"TypeName\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_enum_values";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"EnumTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_enum_values";
        step.args = ::nlohmann::json::parse("{\"valuesField\":\"VALUES\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_def_function";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DefFunctionDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_symbol";
        step.args = ::nlohmann::json::parse("{\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"enclosingScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Function\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_def_params";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DefParamASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_symbol";
        step.args = ::nlohmann::json::parse("{\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Parameter\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_let_symbolic";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ExpressionDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_symbol";
        step.args = ::nlohmann::json::parse("{\"mutable\":{\"kind\":\"literal\",\"value\":false},\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"enclosingScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Let\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_formal_param";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"FormalParamASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_formal_param\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_basedim";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"BasedimDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_basedim\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_dim";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DimDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_dim\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_unit";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"UnitDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_unit\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_tuple_unpack";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"TupleUnpackASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_tuple_unpack\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_prefix";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"PrefixDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_prefix\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_using_context";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"UsingDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_using_context\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_rules_block";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"RulesDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_rules\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_rebase_block";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"RebaseDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_rebase\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_show_block";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ShowDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_show\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_type_case_binding";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"TypeCaseItemASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_symbol";
        step.args = ::nlohmann::json::parse("{\"mutable\":{\"kind\":\"literal\",\"value\":false},\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Let\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_for_var";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ForASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_symbol";
        step.args = ::nlohmann::json::parse("{\"mutable\":{\"kind\":\"literal\",\"value\":true},\"name\":{\"kind\":\"field\",\"name\":\"NAME\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Variable\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_for_var_int_type\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_declare_for_indices\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    pass.postconditions = ::nlohmann::json::parse("[]");
    package.passes.push_back(std::move(pass));
  }

  {
    ::bucle::sem::SemanticPass pass;
    pass.name = "validate_reserved_names";
    pass.kind = "binding";
    pass.requires = {"collect_decls"};
    pass.reads = {};
    pass.writes = {};
    pass.traversal.strategy = "walk";
    pass.traversal.order = "preorder";
    pass.traversal.visitChildren = true;
    {
      ::bucle::sem::SemanticOperand operand;
      operand.kind = "root";
      operand.raw = ::nlohmann::json::parse("{\"kind\":\"root\"}");
      pass.traversal.roots.push_back(std::move(operand));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "check_reserved_names";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ProgramASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_reserved_names\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_module_aliases\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    pass.postconditions = ::nlohmann::json::parse("[]");
    package.passes.push_back(std::move(pass));
  }

  {
    ::bucle::sem::SemanticPass pass;
    pass.name = "resolve_names";
    pass.kind = "binding";
    pass.requires = {"build_scopes", "collect_decls", "validate_reserved_names"};
    pass.reads = {"owningScope", "declaredSymbol", "resolvedSymbol"};
    pass.writes = {"resolvedSymbol"};
    pass.traversal.strategy = "walk";
    pass.traversal.order = "preorder";
    pass.traversal.visitChildren = true;
    {
      ::bucle::sem::SemanticOperand operand;
      operand.kind = "root";
      operand.raw = ::nlohmann::json::parse("{\"kind\":\"root\"}");
      pass.traversal.roots.push_back(std::move(operand));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "bind_identifier_uses";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}],\"none\":[{\"args\":{\"role\":\"let_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"var_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"def_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"param_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"for_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"tuple_target_decl\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"module_path\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"field_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"arg_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"fact\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"resolvedSymbol\"}},\"op\":\"if_bound\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "bind_identifier";
        step.args = ::nlohmann::json::parse("{\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"target\":{\"kind\":\"currentNode\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_imported_identifier\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    pass.postconditions = ::nlohmann::json::parse("[]");
    package.passes.push_back(std::move(pass));
  }

  {
    ::bucle::sem::SemanticPass pass;
    pass.name = "check_forward_refs";
    pass.kind = "binding";
    pass.requires = {"resolve_names"};
    pass.reads = {"resolvedSymbol"};
    pass.writes = {};
    pass.traversal.strategy = "walk";
    pass.traversal.order = "preorder";
    pass.traversal.visitChildren = true;
    {
      ::bucle::sem::SemanticOperand operand;
      operand.kind = "root";
      operand.raw = ::nlohmann::json::parse("{\"kind\":\"root\"}");
      pass.traversal.roots.push_back(std::move(operand));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "check_variable_forward_refs";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ProgramASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_check_forward_refs\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    pass.postconditions = ::nlohmann::json::parse("[]");
    package.passes.push_back(std::move(pass));
  }

  {
    ::bucle::sem::SemanticPass pass;
    pass.name = "resolve_builtins";
    pass.kind = "binding";
    pass.requires = {"resolve_names"};
    pass.reads = {"resolvedSymbol"};
    pass.writes = {"resolvedCall", "resolvedSymbol"};
    pass.traversal.strategy = "walk";
    pass.traversal.order = "preorder";
    pass.traversal.visitChildren = true;
    {
      ::bucle::sem::SemanticOperand operand;
      operand.kind = "root";
      operand.raw = ::nlohmann::json::parse("{\"kind\":\"root\"}");
      pass.traversal.roots.push_back(std::move(operand));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "bind_builtin_call";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"CallASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "bind_builtin";
        step.args = ::nlohmann::json::parse("{\"builtinTable\":{\"kind\":\"table\",\"name\":\"builtins\"},\"callee\":{\"kind\":\"field\",\"name\":\"CALLEE\"},\"onlyIfNoResolvedSymbol\":{\"kind\":\"literal\",\"value\":true}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "bind_value_builtin_identifier";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}],\"none\":[{\"args\":{\"role\":\"let_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"var_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"def_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"param_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"for_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"tuple_target_decl\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"module_path\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"field_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"arg_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"fact\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"resolvedCall\"}},\"op\":\"if_bound\"},{\"args\":{\"fact\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"resolvedSymbol\"}},\"op\":\"if_bound\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "bind_builtin_identifier";
        step.args = ::nlohmann::json::parse("{\"table\":\"valueBuiltins\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "validate_call";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"CallASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_call\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    pass.postconditions = ::nlohmann::json::parse("[]");
    package.passes.push_back(std::move(pass));
  }

  {
    ::bucle::sem::SemanticPass pass;
    pass.name = "resolve_types";
    pass.kind = "typing";
    pass.requires = {"collect_decls", "resolve_names", "resolve_builtins"};
    pass.reads = {"resolvedSymbol", "resolvedCall"};
    pass.writes = {"resolvedType", "valueCategory", "constValue"};
    pass.traversal.strategy = "walk";
    pass.traversal.order = "postorder";
    pass.traversal.visitChildren = true;
    {
      ::bucle::sem::SemanticDeferredChildFields entry;
      entry.nodeType = "ForASTNode";
      entry.fields = {"WHERE", "BODY"};
      pass.traversal.deferChildFieldsUntilAfterProcess.push_back(std::move(entry));
    }
    {
      ::bucle::sem::SemanticDeferredChildFields entry;
      entry.nodeType = "TypeCaseItemASTNode";
      entry.fields = {"BODY"};
      pass.traversal.deferChildFieldsUntilAfterProcess.push_back(std::move(entry));
    }
    {
      ::bucle::sem::SemanticDeferredChildFields entry;
      entry.nodeType = "DefFunctionDeclASTNode";
      entry.fields = {"BODY"};
      pass.traversal.deferChildFieldsUntilAfterWalk.push_back(std::move(entry));
    }
    {
      ::bucle::sem::SemanticOperand operand;
      operand.kind = "root";
      operand.raw = ::nlohmann::json::parse("{\"kind\":\"root\"}");
      pass.traversal.roots.push_back(std::move(operand));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "let_value_decl_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"LetValueDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_propagate_name_type\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_apply_source_unit\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_typed_decl_type_is_dim\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_static_array_decl\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_propagate_let_const_value\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "var_value_decl_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"VarValueDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_propagate_name_type\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_apply_source_unit\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_typed_decl_type_is_dim\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_static_array_decl\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "grouped_value_decl_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"GroupedValueDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_grouped_value_types\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_typed_decl_type_is_dim\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "def_param_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DefParamASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_propagate_name_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "def_function_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DefFunctionDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_def_fn_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "def_type_spec_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DefTypeSpecASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_def_type_spec\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "enum_type_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"EnumTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_enum_type_spec";
        step.args = ::nlohmann::json::parse("{\"valuesField\":\"VALUES\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "type_decl_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"TypeDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_type_decl\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "for_var_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ForASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_set_for_var_int_type\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_for_indices\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_check_foreach_structural_mutation\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "quantity_array_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"QuantityArrayTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_quantity_array_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "static_array_type_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"StaticArrayTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_static_array_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "dynarray_type_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DynArrayTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_dynarray_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "view_type_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ViewTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_view_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "sparsearray_type_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"SparseArrayTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_sparsearray_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "sparsematrix_type_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"SparseMatrixTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_sparsematrix_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "view_ctor_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ViewConstructorASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_view_ctor\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "char_literal_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"CharLiteralASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_char_literal\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "string_slice_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"StringSliceASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_string_slice\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "ref_type_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"RefTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_ref_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "ref_expr_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"RefExprASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_ref_expr\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "list_type_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ListTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_list_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "list_constructor_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ListConstructorASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_list_constructor\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "set_type_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"SetTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_set_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "set_constructor_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"SetConstructorASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_set_constructor\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "assoc_type_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"AssocTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_assoc_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "assoc_constructor_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"AssocConstructorASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_assoc_constructor\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "bare_array_type_reject";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ArrayTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_reject_bare_array\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "array_constructor_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ArrayConstructorASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_array_constructor\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "dynarray_constructor_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DynArrayConstructorASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_dynarray_constructor\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "sparsematrix_constructor_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"SparseMatrixConstructorASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_sparsematrix_constructor\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "fixed_string_type_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"FixedStringTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_fixed_string_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "tuple_type_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"TupleTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_tuple_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "tuple_literal_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"TupleLiteralASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_tuple_literal_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "tuple_unpack_types";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"TupleUnpackASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_tuple_unpack_types\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "primitive_type_node";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"PrimitiveTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_type_from_scalar_field";
        step.args = ::nlohmann::json::parse("{\"field\":\"name\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_variant_type\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_value_category";
        step.args = ::nlohmann::json::parse("{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "variant_is_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"VariantIsASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_variant_is\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "variant_as_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"VariantAsASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_variant_as\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "variant_type_case";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"TypeCaseItemASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_variant_type_case\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "variant_match_contract";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"MatchASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_variant_match\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "number_literal";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"NumberLiteralASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "infer_number_type_and_const";
        step.args = ::nlohmann::json::parse("{\"valueField\":\"value\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_value_category";
        step.args = ::nlohmann::json::parse("{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "bool_literal";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"BoolLiteralASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_type";
        step.args = ::nlohmann::json::parse("{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"builtinType\",\"name\":\"bool\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_value_category";
        step.args = ::nlohmann::json::parse("{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_const_literal";
        step.args = ::nlohmann::json::parse("{\"constKind\":{\"kind\":\"literal\",\"value\":\"Bool\"},\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"field\",\"name\":\"text\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "string_literal";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"StringLiteralASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_type";
        step.args = ::nlohmann::json::parse("{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"builtinType\",\"name\":\"string\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_value_category";
        step.args = ::nlohmann::json::parse("{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "identifier_type_from_builtin";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"fact\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"resolvedCall\"}},\"op\":\"if_bound\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_type_from_builtin_call_table";
        step.args = ::nlohmann::json::parse("{\"argumentsField\":\"\",\"table\":\"builtinReturnTypes\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_value_category";
        step.args = ::nlohmann::json::parse("{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "identifier_type_from_symbol";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}],\"none\":[{\"args\":{\"fact\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"resolvedCall\"}},\"op\":\"if_bound\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_type_and_category_from_symbol";
        step.args = ::nlohmann::json::parse("{}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_type_function_name_as_value\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_ref_transparent_deref\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "unary_operator_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"UnaryOpASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "apply_unary_operator_typing";
        step.args = ::nlohmann::json::parse("{\"operand\":{\"kind\":\"field\",\"name\":\"OPERAND\"},\"operatorField\":{\"kind\":\"field\",\"name\":\"op\"},\"table\":{\"kind\":\"table\",\"name\":\"unaryOperatorTyping\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_value_category";
        step.args = ::nlohmann::json::parse("{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_integer_unary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_quantity_unary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_operand_type_error\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "binary_operator_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"BinaryOpASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "apply_binary_operator_typing";
        step.args = ::nlohmann::json::parse("{\"lhs\":{\"kind\":\"field\",\"name\":\"LHS\"},\"operatorField\":{\"kind\":\"field\",\"name\":\"op\"},\"rhs\":{\"kind\":\"field\",\"name\":\"RHS\"},\"table\":{\"kind\":\"table\",\"name\":\"binaryOperatorTyping\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_value_category";
        step.args = ::nlohmann::json::parse("{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_integer_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_integer_promotion_warn\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_power_exponent\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_quantity_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_linalg_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_string_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_record_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_variant_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_enum_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_complex_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_operand_type_error\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "call_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"CallASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_type_from_callee_return_type";
        step.args = ::nlohmann::json::parse("{\"calleeField\":\"CALLEE\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_reject_call_before_definition\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_type_from_builtin_call_table";
        step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGS\",\"table\":\"builtinReturnTypes\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_narrow_cast_type\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_value_category";
        step.args = ::nlohmann::json::parse("{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_real_literal_call_arguments\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_ref_call_arguments\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "validate_call_arguments";
        step.args = ::nlohmann::json::parse("{\"allowNumericWidening\":true,\"argumentItemField\":\"VALUE\",\"argumentsField\":\"ARGS\",\"calleeField\":\"CALLEE\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_linalg_call_type\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_direct_call_type\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_swap_call_type\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_record_construct\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_math_fn_dimensionless_check\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_value_builtin\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_enum_builtin\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_chr_builtin\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_clock_builtin\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_argument_builtin\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_complex_builtin\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_io_call_type\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_net_call_type\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_proc_call_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "dim_name_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DimNameASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_dim_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "dim_binary_op_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DimBinaryOpASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_dim_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "dim_power_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DimPowerASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_dim_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "quantity_type_node";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"QuantityTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_dim_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "primitive_type_as_dim";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"PrimitiveTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_primitive_as_dim\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "formal_param_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"FormalParamASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_propagate_formal_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "member_expr_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"MemberExprASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_io_member_type\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_net_member_type\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_member_expr_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "subscript_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"SubscriptASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_subscript_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "assignment_target_validation";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"AssignmentASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_assignment_target\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_assignment_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "aug_assignment_target_validation";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"AugAssignASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_assignment_target\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_aug_assign_binary_typing\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_integer_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_integer_promotion_warn\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_quantity_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_linalg_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_string_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_record_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_variant_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_enum_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_complex_binary_op\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_operand_type_error\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_aug_assignment_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "show_block_assign_check";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"AssignmentASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_no_pq_assign_in_show\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "show_block_aug_assign_check";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"AugAssignASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_no_pq_assign_in_show\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "let_symbolic_decl_check";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ExpressionDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_check_let_symbolic_decl\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "symbolic_op_check";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"SymbolicASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_check_symbolic_op\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "return_statement_type_check";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ReturnASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_check_return_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "program_frame_storage_check";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ProgramASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_check_frame_storage\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "validate_typed_call";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"CallASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_typed_call\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_fixed_string_call_arguments\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "reject_named_argument";
      rule.match = ::nlohmann::json::parse("{\"any\":[{\"args\":{\"nodeType\":\"CallASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"MemberExprASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"ArrayConstructorASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"DynArrayConstructorASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"ListConstructorASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"SetConstructorASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"AssocConstructorASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"SparseMatrixConstructorASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"ViewConstructorASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_reject_named_argument\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "resolve_symbolic_call";
      rule.match = ::nlohmann::json::parse("{\"any\":[{\"args\":{\"nodeType\":\"LetValueDeclASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"VarValueDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_resolve_symbolic_call\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "quantity_binding_in_using";
      rule.match = ::nlohmann::json::parse("{\"any\":[{\"args\":{\"nodeType\":\"LetValueDeclASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"VarValueDeclASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"GroupedValueDeclASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"TupleUnpackASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"ForASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_require_quantity_in_using\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "check_unused_status";
      rule.match = ::nlohmann::json::parse("{\"any\":[{\"args\":{\"nodeType\":\"StmtItemASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"SequenceItemASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_check_unused_status\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    pass.postconditions = ::nlohmann::json::parse("[]");
    package.passes.push_back(std::move(pass));
  }

  {
    ::bucle::sem::SemanticPass pass;
    pass.name = "fixup_recursive_call_types";
    pass.kind = "typing";
    pass.requires = {"resolve_types"};
    pass.reads = {"resolvedSymbol", "resolvedType"};
    pass.writes = {"resolvedType"};
    pass.traversal.strategy = "walk";
    pass.traversal.order = "postorder";
    pass.traversal.visitChildren = true;
    {
      ::bucle::sem::SemanticOperand operand;
      operand.kind = "root";
      operand.raw = ::nlohmann::json::parse("{\"kind\":\"root\"}");
      pass.traversal.roots.push_back(std::move(operand));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "fixup_call_return_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"CallASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_fixup_call_return_type\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_call_arguments\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_validate_print_builtin\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "def_function_returns_check";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DefFunctionDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_check_function_returns\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "def_function_frame_storage_check";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DefFunctionDeclASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_check_frame_storage\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "foreach_where_bool_check";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ForASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_check_where_bool\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "condition_bool_check";
      rule.match = ::nlohmann::json::parse("{\"any\":[{\"args\":{\"nodeType\":\"IfASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"WhileASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_check_condition_bool\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "unknown_identifier_check";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_check_unknown_identifier\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "cross_frame_read_check";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_check_cross_frame_read\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "wide_literal_check";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ProgramASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_buchar_check_wide_literals\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    pass.postconditions = ::nlohmann::json::parse("[]");
    package.passes.push_back(std::move(pass));
  }

  return package;
}

} // namespace

const ::bucle::sem::SemanticPackage& get_buchar_semantic_package() {
  static const ::bucle::sem::SemanticPackage package = build_package();
  return package;
}

} // namespace bucle::langs::buchar::sem
