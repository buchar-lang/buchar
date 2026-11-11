// =============================================
// File: languages\pascalli\sem\src\package.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/sem/package.hpp>

#include <utility>

#include <nlohmann/json.hpp>

namespace bucle::langs::pascalli::sem {
namespace {

::bucle::sem::SemanticPackage build_package() {
  ::bucle::sem::SemanticPackage package;
  package.language = "pascalli";
  package.contractVersion = 1;
  package.cppNamespace = "bucle::langs::pascalli::sem";
  package.generatedOutRoot = "out/generated/languages/pascalli/sem";
  package.namePolicy.caseSensitive = false;
  package.namePolicy.canonicalization = "ascii";
  package.builtinTypes = {"error", "void", "integer", "real", "boolean", "string", "char", "byte", "shortint", "word", "longword"};
  package.tables = ::nlohmann::json::parse("{\"binaryOperatorTyping\":[{\"lhsType\":\"scalar\",\"operator\":\"+\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"scalar\",\"operator\":\"-\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"scalar\",\"operator\":\"*\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"numeric\",\"operator\":\"/\",\"resultType\":\"real\",\"rhsType\":\"numeric\"},{\"lhsType\":\"integer\",\"operator\":\"div\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"mod\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"shl\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"shr\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"<<\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\">>\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"and\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"or\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"xor\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"boolean\",\"operator\":\"and\",\"resultType\":\"boolean\",\"rhsType\":\"boolean\"},{\"lhsType\":\"boolean\",\"operator\":\"or\",\"resultType\":\"boolean\",\"rhsType\":\"boolean\"},{\"lhsType\":\"boolean\",\"operator\":\"xor\",\"resultType\":\"boolean\",\"rhsType\":\"boolean\"},{\"lhsType\":\"numeric\",\"operator\":\"=\",\"resultType\":\"boolean\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\"<>\",\"resultType\":\"boolean\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\"<\",\"resultType\":\"boolean\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\"<=\",\"resultType\":\"boolean\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\">\",\"resultType\":\"boolean\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\">=\",\"resultType\":\"boolean\",\"rhsType\":\"numeric\"},{\"lhsType\":\"boolean\",\"operator\":\"=\",\"resultType\":\"boolean\",\"rhsType\":\"boolean\"},{\"lhsType\":\"boolean\",\"operator\":\"<>\",\"resultType\":\"boolean\",\"rhsType\":\"boolean\"},{\"lhsType\":\"string\",\"operator\":\"=\",\"resultType\":\"boolean\",\"rhsType\":\"string\"},{\"lhsType\":\"string\",\"operator\":\"<>\",\"resultType\":\"boolean\",\"rhsType\":\"string\"},{\"lhsType\":\"pointer\",\"operator\":\"=\",\"resultType\":\"boolean\",\"rhsType\":\"pointer\"},{\"lhsType\":\"pointer\",\"operator\":\"<>\",\"resultType\":\"boolean\",\"rhsType\":\"pointer\"},{\"lhsType\":\"ordinal\",\"operator\":\"+\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"-\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"*\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"div\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"mod\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"=\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"<>\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"<\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"<=\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\">\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\">=\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"+\",\"resultType\":\"real\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"+\",\"resultType\":\"real\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"-\",\"resultType\":\"real\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"-\",\"resultType\":\"real\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"*\",\"resultType\":\"real\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"*\",\"resultType\":\"real\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"/\",\"resultType\":\"real\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"/\",\"resultType\":\"real\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"/\",\"resultType\":\"real\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"=\",\"resultType\":\"boolean\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"=\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"<>\",\"resultType\":\"boolean\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"<>\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"<\",\"resultType\":\"boolean\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"<\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"<=\",\"resultType\":\"boolean\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"<=\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\">\",\"resultType\":\"boolean\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\">\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\">=\",\"resultType\":\"boolean\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\">=\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"and\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"or\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"xor\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"shl\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"shr\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"<<\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\">>\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"in\",\"resultType\":\"boolean\",\"rhsType\":\"set\"},{\"lhsType\":\"set\",\"operator\":\"+\",\"resultType\":\"lhs\",\"rhsType\":\"set\"},{\"lhsType\":\"set\",\"operator\":\"*\",\"resultType\":\"lhs\",\"rhsType\":\"set\"},{\"lhsType\":\"set\",\"operator\":\"-\",\"resultType\":\"lhs\",\"rhsType\":\"set\"}],\"builtinReturnTypes\":{\"Abs\":\"arg0\",\"ArgumentCount\":\"integer\",\"ArgumentString\":\"string\",\"Chr\":\"char\",\"Concat\":\"string\",\"Copy\":\"string\",\"CycleCount\":\"integer\",\"InputLn\":\"string\",\"Length\":\"integer\",\"MonotonicSeconds\":\"real\",\"Ord\":\"integer\",\"Pos\":\"integer\",\"Pred\":\"arg0\",\"ProcessRun\":\"integer\",\"Round\":\"integer\",\"Sqr\":\"arg0\",\"Sqrt\":\"real\",\"Succ\":\"arg0\",\"Trunc\":\"integer\",\"UnixMilliseconds\":\"integer\"},\"builtins\":{\"abs\":\"Abs\",\"captureprocess\":\"ProcessCapture\",\"chr\":\"Chr\",\"concat\":\"Concat\",\"copy\":\"Copy\",\"delete\":\"Delete\",\"executeprocess\":\"ProcessRun\",\"insert\":\"Insert\",\"length\":\"Length\",\"ord\":\"Ord\",\"paramstr\":\"ArgumentString\",\"pos\":\"Pos\",\"pred\":\"Pred\",\"read\":\"Read\",\"readln\":\"ReadLn\",\"round\":\"Round\",\"sqr\":\"Sqr\",\"sqrt\":\"Sqrt\",\"succ\":\"Succ\",\"trunc\":\"Trunc\",\"write\":\"Write\",\"writeln\":\"WriteLn\"},\"declarationRoles\":[\"program_name\",\"procedure_name\",\"function_name\",\"variable_declaration\",\"parameter\",\"const_declaration\",\"label_declaration\",\"type_name_declaration\",\"field_name_declaration\",\"field_name\",\"enum_value_declaration\"],\"unaryOperatorTyping\":[{\"operandType\":\"scalar\",\"operator\":\"+\",\"resultType\":\"join\"},{\"operandType\":\"scalar\",\"operator\":\"-\",\"resultType\":\"join\"},{\"operandType\":\"boolean\",\"operator\":\"not\",\"resultType\":\"boolean\"},{\"operandType\":\"integer\",\"operator\":\"not\",\"resultType\":\"integer\"},{\"operandType\":\"ordinal\",\"operator\":\"+\",\"resultType\":\"integer\"},{\"operandType\":\"ordinal\",\"operator\":\"-\",\"resultType\":\"integer\"},{\"operandType\":\"ordinal\",\"operator\":\"not\",\"resultType\":\"integer\"}],\"valueBuiltins\":{\"inputln\":\"InputLn\",\"msecnow\":\"UnixMilliseconds\",\"now\":\"MonotonicSeconds\",\"paramcount\":\"ArgumentCount\",\"ticks\":\"CycleCount\"}}");
  package.hooks = ::nlohmann::json::parse("{\"pascalli.assign_declared_type_to_identifier_sequence\":{\"description\":\"Assign one resolved declaration type to all symbols and declaration-site identifiers inside a sequence field.\",\"kind\":\"declaration\"}}");
  package.raw = ::nlohmann::json::parse("{\"builtinTypes\":[\"error\",\"void\",\"integer\",\"real\",\"boolean\",\"string\",\"char\",\"byte\",\"shortint\",\"word\",\"longword\"],\"contractVersion\":1,\"cppNamespace\":\"bucle::langs::pascalli::sem\",\"extensions\":{\"bridgePasses\":[{\"name\":\"resolve-uses\",\"phase\":\"pre-package\",\"preserveContextFields\":[\"scopes\",\"symbols\",\"unitScopes\",\"unitFilePaths\",\"unitInitNames\",\"unitFinalNames\",\"unitInitSet\",\"unitFinalSet\"]}],\"hookHeader\":\"bucle/langs/pascalli/sem/json_hooks.hpp\",\"hookRegistrar\":\"registerPascalliSemExtensions\"},\"generatedOutRoot\":\"out/generated/languages/pascalli/sem\",\"hooks\":{\"pascalli.assign_declared_type_to_identifier_sequence\":{\"description\":\"Assign one resolved declaration type to all symbols and declaration-site identifiers inside a sequence field.\",\"kind\":\"declaration\"}},\"language\":\"pascalli\",\"namePolicy\":{\"canonicalization\":\"ascii\",\"caseSensitive\":false,\"literalIntTypeName\":\"integer\",\"literalRealTypeName\":\"real\"},\"passes\":[{\"kind\":\"scope\",\"name\":\"build_scopes\",\"postconditions\":[],\"reads\":[],\"rules\":[{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ProgramDeclarationASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"program_global_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"literal\",\"value\":null},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Global\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"UnitDeclarationASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"unit_global_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"literal\",\"value\":null},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Global\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ProcedureDeclarationASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"procedure_routine_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Routine\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"FunctionDeclarationASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"function_routine_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Routine\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ProcedureTypeSpecASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"procedure_type_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Type\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"FunctionTypeSpecASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"function_type_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Type\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"CompoundStatementASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"compound_block_scope\",\"steps\":[{\"args\":{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Block\"}},\"op\":\"create_scope\"},{\"args\":{\"scopeFromOwner\":{\"kind\":\"currentNode\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"set_owning_scope\"}]}],\"traversal\":{\"order\":\"preorder\",\"roots\":[{\"kind\":\"root\"}],\"strategy\":\"walk\"},\"writes\":[\"owningScope\"]},{\"kind\":\"declaration\",\"name\":\"collect_decls\",\"postconditions\":[],\"reads\":[\"owningScope\"],\"requires\":[\"build_scopes\"],\"rules\":[{\"control\":\"continue\",\"match\":{\"any\":[{\"args\":{\"nodeType\":\"ProgramDeclarationASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"UnitDeclarationASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_process_surface_names\",\"steps\":[{\"args\":{\"fn\":\"hook_pascalli_declare_proc_names\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ProcedureDeclarationASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_procedure_symbol\",\"steps\":[{\"args\":{\"name\":{\"kind\":\"field\",\"name\":\"IDENT\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"enclosingScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Procedure\"}},\"op\":\"declare_symbol\"},{\"args\":{\"fn\":\"hook_forward_decl_mark\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"FunctionDeclarationASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_function_symbol\",\"steps\":[{\"args\":{\"name\":{\"kind\":\"field\",\"name\":\"IDENT\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"enclosingScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Function\"}},\"op\":\"declare_symbol\"},{\"args\":{\"fn\":\"hook_forward_decl_mark\"},\"op\":\"hook_call\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ParamDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_parameters\",\"steps\":[{\"args\":{\"names\":{\"kind\":\"field\",\"name\":\"IDENTIFIERS\"},\"recordDeclIdentifiers\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Parameter\"}},\"op\":\"declare_symbols_from_sequence\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"VarDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_variables\",\"steps\":[{\"args\":{\"names\":{\"kind\":\"field\",\"name\":\"IDENTIFIERS\"},\"recordDeclIdentifiers\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Variable\"}},\"op\":\"declare_symbols_from_sequence\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ConstDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_const_symbol\",\"steps\":[{\"args\":{\"name\":{\"kind\":\"field\",\"name\":\"IDENT\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Constant\"}},\"op\":\"declare_symbol\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"LabelDeclarationBlockASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_labels\",\"steps\":[{\"args\":{\"names\":{\"kind\":\"field\",\"name\":\"LABELS\"},\"recordDeclIdentifiers\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Label\"}},\"op\":\"declare_symbols_from_sequence\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"TypeAliasDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"declare_type_alias\",\"steps\":[{\"args\":{\"identField\":\"IDENT\",\"typeField\":\"TYPE\"},\"op\":\"declare_type_alias\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"EnumTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"enum_values_collect\",\"steps\":[{\"args\":{\"valuesField\":\"VALUES\"},\"op\":\"declare_enum_values\"}]}],\"traversal\":{\"order\":\"preorder\",\"roots\":[{\"kind\":\"root\"}],\"strategy\":\"walk\"},\"writes\":[\"declaredSymbol\",\"resolvedSymbol\"]},{\"kind\":\"binding\",\"name\":\"resolve_names\",\"postconditions\":[],\"reads\":[\"owningScope\",\"declaredSymbol\",\"resolvedSymbol\"],\"requires\":[\"build_scopes\",\"collect_decls\"],\"rules\":[{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}],\"none\":[{\"args\":{\"role\":\"program_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"procedure_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"function_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"variable_declaration\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"parameter\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"const_declaration\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"label_declaration\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"field_name_declaration\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"field_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"enum_value_declaration\"},\"op\":\"match_identifier_role\"},{\"args\":{\"fact\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"resolvedSymbol\"}},\"op\":\"if_bound\"}]},\"name\":\"bind_identifier_uses\",\"steps\":[{\"args\":{\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"target\":{\"kind\":\"currentNode\"}},\"op\":\"bind_identifier\"}]}],\"traversal\":{\"order\":\"preorder\",\"roots\":[{\"kind\":\"root\"}],\"strategy\":\"walk\"},\"writes\":[\"resolvedSymbol\"]},{\"kind\":\"binding\",\"name\":\"resolve_builtins\",\"postconditions\":[],\"reads\":[\"resolvedSymbol\"],\"requires\":[\"resolve_names\"],\"rules\":[{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ProcedureCallStatementASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"bind_builtin_procedure_call\",\"steps\":[{\"args\":{\"builtinTable\":{\"kind\":\"table\",\"name\":\"builtins\"},\"callee\":{\"kind\":\"field\",\"name\":\"CALLEE\"},\"onlyIfNoResolvedSymbol\":{\"kind\":\"literal\",\"value\":true}},\"op\":\"bind_builtin\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"FunctionCallASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"bind_builtin_function_call\",\"steps\":[{\"args\":{\"builtinTable\":{\"kind\":\"table\",\"name\":\"builtins\"},\"callee\":{\"kind\":\"field\",\"name\":\"CALLEE\"},\"onlyIfNoResolvedSymbol\":{\"kind\":\"literal\",\"value\":true}},\"op\":\"bind_builtin\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"bind_builtin_value_identifiers\",\"steps\":[{\"args\":{\"table\":\"valueBuiltins\"},\"op\":\"bind_builtin_identifier\"}]}],\"traversal\":{\"order\":\"preorder\",\"roots\":[{\"kind\":\"root\"}],\"strategy\":\"walk\"},\"writes\":[\"resolvedCall\",\"resolvedSymbol\"]},{\"kind\":\"typing\",\"name\":\"resolve_types\",\"postconditions\":[],\"reads\":[\"resolvedSymbol\",\"resolvedCall\"],\"requires\":[\"collect_decls\",\"resolve_names\",\"resolve_builtins\"],\"rules\":[{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"TypeSpecificationItemASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"type_specification_item\",\"steps\":[{\"args\":{\"field\":\"tname\"},\"op\":\"set_type_from_scalar_field\"},{\"args\":{\"fn\":\"hook_pascalli_check_type_name\"},\"op\":\"hook_call\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"FixedStringTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"fixed_string_type_specification\",\"steps\":[{\"args\":{\"fn\":\"hook_resolve_fixed_string_type\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ArrayTypeSpecificationASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"array_type_specification\",\"steps\":[{\"args\":{\"elementTypeField\":\"ELEMENT_TYPE\",\"highField\":\"HIGH\",\"lowField\":\"LOW\"},\"op\":\"resolve_array_type_spec\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"TypeAliasDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"type_alias_resolve\",\"steps\":[{\"args\":{\"identField\":\"IDENT\",\"typeField\":\"TYPE\"},\"op\":\"resolve_type_alias\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"TypeAliasDeclarationBlockASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"type_section_forward_pointers\",\"steps\":[{\"args\":{\"fn\":\"hook_pascalli_resolve_forward_pointers\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"RecordTypeSpecificationASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"record_type_specification\",\"steps\":[{\"args\":{\"fieldsField\":\"FIELDS\"},\"op\":\"resolve_record_type_spec\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"EnumTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"enum_type_specification\",\"steps\":[{\"args\":{\"valuesField\":\"VALUES\"},\"op\":\"resolve_enum_type_spec\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"SubrangeTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"subrange_type_specification\",\"steps\":[{\"args\":{\"highField\":\"HIGH\",\"lowField\":\"LOW\"},\"op\":\"resolve_subrange_type_spec\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"FieldAccessASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"field_access_type\",\"steps\":[{\"args\":{\"arrayVarField\":\"ARRAY_VAR\",\"callFunctionBase\":true,\"fieldNameField\":\"FIELD_NAME\",\"recordVarField\":\"RECORD_VAR\",\"roleField\":\"role\"},\"op\":\"resolve_field_access_type\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"PointerTypeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"pointer_type_specification\",\"steps\":[{\"args\":{\"elementField\":\"ELEMENT_TYPE\"},\"op\":\"resolve_pointer_type_spec\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"SetTypeSpecASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"set_type_specification\",\"steps\":[{\"args\":{\"elementTypeField\":\"ELEMENT_TYPE\"},\"op\":\"resolve_set_type_spec\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"SetElementRangeASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"set_element_range_type\",\"steps\":[{\"args\":{\"fn\":\"hook_pascalli_set_range_bounds\"},\"op\":\"hook_call\"},{\"args\":{\"lowField\":\"LOW\"},\"op\":\"resolve_set_element_range_type\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"break_node_rules\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"SetLiteralASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"set_literal_type\",\"steps\":[{\"args\":{\"fn\":\"hook_pascalli_set_literal_elements\"},\"op\":\"hook_call\"},{\"args\":{\"elementsField\":\"ELEMENTS\"},\"op\":\"resolve_set_literal_type\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ProcedureTypeSpecASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"procedure_type_specification\",\"steps\":[{\"args\":{\"identField\":\"\",\"paramBlockItemsField\":\"PARAMETERS\",\"paramItemIdentifiersField\":\"IDENTIFIERS\",\"parametersField\":\"PARAMETERS\",\"routineKind\":\"Procedure\"},\"op\":\"build_routine_type\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"FunctionTypeSpecASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"function_type_specification\",\"steps\":[{\"args\":{\"identField\":\"\",\"paramBlockItemsField\":\"PARAMETERS\",\"paramItemIdentifiersField\":\"IDENTIFIERS\",\"parametersField\":\"PARAMETERS\",\"returnTypeField\":\"RETURN_TYPE\",\"routineKind\":\"Function\"},\"op\":\"build_routine_type\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DereferenceASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"deref_type\",\"steps\":[{\"args\":{\"callFunctionBase\":true,\"ptrField\":\"POINTER\",\"roleField\":\"role\"},\"op\":\"resolve_deref_type\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"AddressOfASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"address_of_type\",\"steps\":[{\"args\":{\"varField\":\"VARIABLE\"},\"op\":\"resolve_address_of_type\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"NilLiteralASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"nil_literal_type\",\"steps\":[{\"args\":{},\"op\":\"resolve_nil_literal_type\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"NewStmtASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"new_stmt_validate\",\"steps\":[{\"args\":{\"ptrVarField\":\"POINTER_VAR\"},\"op\":\"resolve_new_stmt\"},{\"args\":{\"dereferenceField\":\"POINTER\",\"elementBaseField\":\"ARRAY_VAR\",\"fieldBaseField\":\"RECORD_VAR\",\"lhsField\":\"POINTER_VAR\"},\"op\":\"validate_assignment_lhs\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"DisposeStmtASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"dispose_stmt_validate\",\"steps\":[{\"args\":{\"ptrVarField\":\"POINTER_VAR\"},\"op\":\"resolve_dispose_stmt\"},{\"args\":{\"dereferenceField\":\"POINTER\",\"elementBaseField\":\"ARRAY_VAR\",\"fieldBaseField\":\"RECORD_VAR\",\"lhsField\":\"POINTER_VAR\"},\"op\":\"validate_assignment_lhs\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"NumberASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"number_literal\",\"steps\":[{\"args\":{\"valueField\":\"value\"},\"op\":\"infer_number_type_and_const\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"StringASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"string_literal\",\"steps\":[{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"builtinType\",\"name\":\"string\"}},\"op\":\"set_type\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"},{\"args\":{\"constKind\":{\"kind\":\"literal\",\"value\":\"String\"},\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"field\",\"name\":\"text\"}},\"op\":\"set_const_literal\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"BooleanASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"boolean_literal\",\"steps\":[{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"builtinType\",\"name\":\"boolean\"}},\"op\":\"set_type\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"},{\"args\":{\"constKind\":{\"kind\":\"literal\",\"value\":\"Bool\"},\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"field\",\"name\":\"value\"}},\"op\":\"set_const_literal\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"builtin_identifier_type\",\"steps\":[{\"args\":{\"table\":\"builtinReturnTypes\"},\"op\":\"set_type_from_builtin_call_table\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}],\"none\":[{\"args\":{\"fact\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"resolvedCall\"}},\"op\":\"if_bound\"}]},\"name\":\"identifier_type_from_symbol\",\"steps\":[{\"args\":{\"callRole\":\"variable_operand_rhs\",\"roleField\":\"role\"},\"op\":\"set_type_and_category_from_symbol\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ArrayAccessASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"array_access_type\",\"steps\":[{\"args\":{\"arrayVarField\":\"ARRAY_VAR\",\"callFunctionBase\":true,\"indexField\":\"INDEX\",\"recordVarField\":\"RECORD_VAR\",\"roleField\":\"role\"},\"op\":\"resolve_array_access_type\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ParamDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"parameter_decl_type\",\"steps\":[{\"args\":{\"fn\":\"hook_resolve_set_type_for_decl\"},\"op\":\"hook_call\"},{\"args\":{\"identifiersField\":\"IDENTIFIERS\",\"typeChildField\":\"TYPE\"},\"op\":\"propagate_child_type_to_declaration\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"VarDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"variable_decl_type\",\"steps\":[{\"args\":{\"fn\":\"hook_resolve_set_type_for_decl\"},\"op\":\"hook_call\"},{\"args\":{\"identifiersField\":\"IDENTIFIERS\",\"typeChildField\":\"TYPE\"},\"op\":\"propagate_child_type_to_declaration\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ConstDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"const_decl_type_and_value\",\"steps\":[{\"args\":{\"fn\":\"hook_fold_const_declaration\"},\"op\":\"hook_call\"},{\"args\":{\"identField\":\"IDENT\",\"valueChildField\":\"VALUE\"},\"op\":\"propagate_const_value\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ProcedureDeclarationASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"procedure_decl_type\",\"steps\":[{\"args\":{\"fn\":\"hook_procedure_decl_type\"},\"op\":\"hook_call\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"FunctionDeclarationASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"function_decl_type\",\"steps\":[{\"args\":{\"fn\":\"hook_function_decl_type\"},\"op\":\"hook_call\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"UnaryOperatorASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"unary_operator_type\",\"steps\":[{\"args\":{\"fn\":\"hook_resolve_unary_operator_type\"},\"op\":\"hook_call\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"BinaryOperatorASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"binary_operator_type\",\"steps\":[{\"args\":{\"fn\":\"hook_resolve_binary_operator_type\"},\"op\":\"hook_call\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"FunctionCallASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"function_call_type\",\"steps\":[{\"args\":{\"fn\":\"hook_pascalli_char_literal_arguments\"},\"op\":\"hook_call\"},{\"args\":{\"calleeField\":\"CALLEE\"},\"op\":\"set_type_from_callee_return_type\"},{\"args\":{\"argumentsField\":\"ARGUMENTS\",\"table\":\"builtinReturnTypes\"},\"op\":\"set_type_from_builtin_call_table\"},{\"args\":{\"fn\":\"hook_pascalli_proc_call_type\"},\"op\":\"hook_call\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ProcedureCallStatementASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"procedure_call_statement_type\",\"steps\":[{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"builtinType\",\"name\":\"void\"}},\"op\":\"set_type\"},{\"args\":{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"literal\",\"value\":\"RValue\"}},\"op\":\"set_value_category\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"AssignmentStatementASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"assignment_lhs_mutability\",\"steps\":[{\"args\":{\"dereferenceField\":\"POINTER\",\"elementBaseField\":\"ARRAY_VAR\",\"fieldBaseField\":\"RECORD_VAR\",\"lhsField\":\"LHS\"},\"op\":\"validate_assignment_lhs\"}]}],\"traversal\":{\"deferChildFieldsUntilAfterProcess\":[{\"fields\":[\"IMPLEMENTATION\"],\"nodeType\":\"FunctionDeclarationASTNode\"}],\"order\":\"postorder\",\"roots\":[{\"kind\":\"root\"}],\"strategy\":\"walk\"},\"writes\":[\"resolvedType\",\"valueCategory\",\"constValue\"]},{\"kind\":\"validation\",\"name\":\"validate_contracts\",\"postconditions\":[],\"reads\":[\"resolvedSymbol\",\"resolvedCall\",\"resolvedType\",\"valueCategory\"],\"requires\":[\"resolve_types\"],\"rules\":[{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"FunctionCallASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"validate_function_call\",\"steps\":[{\"args\":{\"calleeField\":\"CALLEE\"},\"op\":\"set_type_from_callee_return_type\"},{\"args\":{\"argumentsField\":\"ARGUMENTS\",\"table\":\"builtinReturnTypes\"},\"op\":\"set_type_from_builtin_call_table\"},{\"args\":{\"fn\":\"hook_pascalli_char_literal_arguments\"},\"op\":\"hook_call\"},{\"args\":{\"argumentsField\":\"ARGUMENTS\",\"calleeField\":\"CALLEE\",\"dereferenceField\":\"POINTER\",\"diagnoseArity\":true,\"elementBaseField\":\"ARRAY_VAR\",\"fieldBaseField\":\"RECORD_VAR\"},\"op\":\"validate_call_arguments\"},{\"args\":{\"fn\":\"hook_validate_fixed_string_call\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_pascalli_proc_call_validate\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ProcedureCallStatementASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"validate_procedure_call\",\"steps\":[{\"args\":{\"fn\":\"hook_pascalli_char_literal_arguments\"},\"op\":\"hook_call\"},{\"args\":{\"argumentsField\":\"ARGUMENTS\",\"calleeField\":\"CALLEE\",\"dereferenceField\":\"POINTER\",\"diagnoseArity\":true,\"elementBaseField\":\"ARRAY_VAR\",\"fieldBaseField\":\"RECORD_VAR\"},\"op\":\"validate_call_arguments\"},{\"args\":{\"calleeField\":\"CALLEE\"},\"op\":\"validate_callee_is_procedure\"},{\"args\":{\"fn\":\"hook_validate_fixed_string_call\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"CaseStatementASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"validate_case_labels\",\"steps\":[{\"args\":{\"fn\":\"hook_pascalli_validate_case_labels\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"ForStatementASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"validate_for_bounds\",\"steps\":[{\"args\":{\"fn\":\"hook_pascalli_validate_for_bounds\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"AssignmentStatementASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"validate_assignment\",\"steps\":[{\"args\":{\"fn\":\"hook_validate_assignment\"},\"op\":\"hook_call\"}]},{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"validate_identifier\",\"steps\":[{\"args\":{\"fn\":\"hook_pascalli_check_unknown_identifier\"},\"op\":\"hook_call\"},{\"args\":{\"fn\":\"hook_pascalli_check_redeclaration\"},\"op\":\"hook_call\"}]}],\"traversal\":{\"order\":\"postorder\",\"roots\":[{\"kind\":\"root\"}],\"strategy\":\"walk\"},\"writes\":[\"resolvedType\"]},{\"kind\":\"validation\",\"name\":\"validate_function_names\",\"postconditions\":[],\"reads\":[\"resolvedSymbol\",\"resolvedType\",\"owningScope\"],\"requires\":[\"validate_contracts\"],\"rules\":[{\"control\":\"continue\",\"match\":{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}]},\"name\":\"validate_function_name_arguments\",\"steps\":[{\"args\":{\"fn\":\"hook_pascalli_check_function_name_arguments\"},\"op\":\"hook_call\"}]}],\"traversal\":{\"order\":\"postorder\",\"roots\":[{\"kind\":\"root\"}],\"strategy\":\"walk\"},\"writes\":[\"resolvedType\"]}],\"tables\":{\"binaryOperatorTyping\":[{\"lhsType\":\"scalar\",\"operator\":\"+\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"scalar\",\"operator\":\"-\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"scalar\",\"operator\":\"*\",\"resultType\":\"join\",\"rhsType\":\"scalar\"},{\"lhsType\":\"numeric\",\"operator\":\"/\",\"resultType\":\"real\",\"rhsType\":\"numeric\"},{\"lhsType\":\"integer\",\"operator\":\"div\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"mod\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"shl\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"shr\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"<<\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\">>\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"and\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"or\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"integer\",\"operator\":\"xor\",\"resultType\":\"integer\",\"rhsType\":\"integer\"},{\"lhsType\":\"boolean\",\"operator\":\"and\",\"resultType\":\"boolean\",\"rhsType\":\"boolean\"},{\"lhsType\":\"boolean\",\"operator\":\"or\",\"resultType\":\"boolean\",\"rhsType\":\"boolean\"},{\"lhsType\":\"boolean\",\"operator\":\"xor\",\"resultType\":\"boolean\",\"rhsType\":\"boolean\"},{\"lhsType\":\"numeric\",\"operator\":\"=\",\"resultType\":\"boolean\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\"<>\",\"resultType\":\"boolean\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\"<\",\"resultType\":\"boolean\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\"<=\",\"resultType\":\"boolean\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\">\",\"resultType\":\"boolean\",\"rhsType\":\"numeric\"},{\"lhsType\":\"numeric\",\"operator\":\">=\",\"resultType\":\"boolean\",\"rhsType\":\"numeric\"},{\"lhsType\":\"boolean\",\"operator\":\"=\",\"resultType\":\"boolean\",\"rhsType\":\"boolean\"},{\"lhsType\":\"boolean\",\"operator\":\"<>\",\"resultType\":\"boolean\",\"rhsType\":\"boolean\"},{\"lhsType\":\"string\",\"operator\":\"=\",\"resultType\":\"boolean\",\"rhsType\":\"string\"},{\"lhsType\":\"string\",\"operator\":\"<>\",\"resultType\":\"boolean\",\"rhsType\":\"string\"},{\"lhsType\":\"pointer\",\"operator\":\"=\",\"resultType\":\"boolean\",\"rhsType\":\"pointer\"},{\"lhsType\":\"pointer\",\"operator\":\"<>\",\"resultType\":\"boolean\",\"rhsType\":\"pointer\"},{\"lhsType\":\"ordinal\",\"operator\":\"+\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"-\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"*\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"div\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"mod\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"=\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"<>\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"<\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"<=\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\">\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\">=\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"+\",\"resultType\":\"real\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"+\",\"resultType\":\"real\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"-\",\"resultType\":\"real\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"-\",\"resultType\":\"real\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"*\",\"resultType\":\"real\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"*\",\"resultType\":\"real\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"/\",\"resultType\":\"real\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"/\",\"resultType\":\"real\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"/\",\"resultType\":\"real\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"=\",\"resultType\":\"boolean\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"=\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"<>\",\"resultType\":\"boolean\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"<>\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"<\",\"resultType\":\"boolean\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"<\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"<=\",\"resultType\":\"boolean\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\"<=\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\">\",\"resultType\":\"boolean\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\">\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\">=\",\"resultType\":\"boolean\",\"rhsType\":\"real\"},{\"lhsType\":\"real\",\"operator\":\">=\",\"resultType\":\"boolean\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"and\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"or\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"xor\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"shl\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"shr\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"<<\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\">>\",\"resultType\":\"integer\",\"rhsType\":\"ordinal\"},{\"lhsType\":\"ordinal\",\"operator\":\"in\",\"resultType\":\"boolean\",\"rhsType\":\"set\"},{\"lhsType\":\"set\",\"operator\":\"+\",\"resultType\":\"lhs\",\"rhsType\":\"set\"},{\"lhsType\":\"set\",\"operator\":\"*\",\"resultType\":\"lhs\",\"rhsType\":\"set\"},{\"lhsType\":\"set\",\"operator\":\"-\",\"resultType\":\"lhs\",\"rhsType\":\"set\"}],\"builtinReturnTypes\":{\"Abs\":\"arg0\",\"ArgumentCount\":\"integer\",\"ArgumentString\":\"string\",\"Chr\":\"char\",\"Concat\":\"string\",\"Copy\":\"string\",\"CycleCount\":\"integer\",\"InputLn\":\"string\",\"Length\":\"integer\",\"MonotonicSeconds\":\"real\",\"Ord\":\"integer\",\"Pos\":\"integer\",\"Pred\":\"arg0\",\"ProcessRun\":\"integer\",\"Round\":\"integer\",\"Sqr\":\"arg0\",\"Sqrt\":\"real\",\"Succ\":\"arg0\",\"Trunc\":\"integer\",\"UnixMilliseconds\":\"integer\"},\"builtins\":{\"abs\":\"Abs\",\"captureprocess\":\"ProcessCapture\",\"chr\":\"Chr\",\"concat\":\"Concat\",\"copy\":\"Copy\",\"delete\":\"Delete\",\"executeprocess\":\"ProcessRun\",\"insert\":\"Insert\",\"length\":\"Length\",\"ord\":\"Ord\",\"paramstr\":\"ArgumentString\",\"pos\":\"Pos\",\"pred\":\"Pred\",\"read\":\"Read\",\"readln\":\"ReadLn\",\"round\":\"Round\",\"sqr\":\"Sqr\",\"sqrt\":\"Sqrt\",\"succ\":\"Succ\",\"trunc\":\"Trunc\",\"write\":\"Write\",\"writeln\":\"WriteLn\"},\"declarationRoles\":[\"program_name\",\"procedure_name\",\"function_name\",\"variable_declaration\",\"parameter\",\"const_declaration\",\"label_declaration\",\"type_name_declaration\",\"field_name_declaration\",\"field_name\",\"enum_value_declaration\"],\"unaryOperatorTyping\":[{\"operandType\":\"scalar\",\"operator\":\"+\",\"resultType\":\"join\"},{\"operandType\":\"scalar\",\"operator\":\"-\",\"resultType\":\"join\"},{\"operandType\":\"boolean\",\"operator\":\"not\",\"resultType\":\"boolean\"},{\"operandType\":\"integer\",\"operator\":\"not\",\"resultType\":\"integer\"},{\"operandType\":\"ordinal\",\"operator\":\"+\",\"resultType\":\"integer\"},{\"operandType\":\"ordinal\",\"operator\":\"-\",\"resultType\":\"integer\"},{\"operandType\":\"ordinal\",\"operator\":\"not\",\"resultType\":\"integer\"}],\"valueBuiltins\":{\"inputln\":\"InputLn\",\"msecnow\":\"UnixMilliseconds\",\"now\":\"MonotonicSeconds\",\"paramcount\":\"ArgumentCount\",\"ticks\":\"CycleCount\"}}}");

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
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ProgramDeclarationASTNode\"},\"op\":\"match_node_type\"}]}");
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
      rule.name = "unit_global_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"UnitDeclarationASTNode\"},\"op\":\"match_node_type\"}]}");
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
      rule.name = "procedure_routine_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ProcedureDeclarationASTNode\"},\"op\":\"match_node_type\"}]}");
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
      rule.name = "function_routine_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"FunctionDeclarationASTNode\"},\"op\":\"match_node_type\"}]}");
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
      rule.name = "procedure_type_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ProcedureTypeSpecASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_scope";
        step.args = ::nlohmann::json::parse("{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Type\"}}");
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
      rule.name = "function_type_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"FunctionTypeSpecASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "create_scope";
        step.args = ::nlohmann::json::parse("{\"ownerNode\":{\"kind\":\"currentNode\"},\"parentScope\":{\"kind\":\"enclosingScope\"},\"scopeKind\":{\"kind\":\"literal\",\"value\":\"Type\"}}");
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
      rule.name = "compound_block_scope";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"CompoundStatementASTNode\"},\"op\":\"match_node_type\"}]}");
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
      rule.name = "declare_process_surface_names";
      rule.match = ::nlohmann::json::parse("{\"any\":[{\"args\":{\"nodeType\":\"ProgramDeclarationASTNode\"},\"op\":\"match_node_type\"},{\"args\":{\"nodeType\":\"UnitDeclarationASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_pascalli_declare_proc_names\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_procedure_symbol";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ProcedureDeclarationASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_symbol";
        step.args = ::nlohmann::json::parse("{\"name\":{\"kind\":\"field\",\"name\":\"IDENT\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"enclosingScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Procedure\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_forward_decl_mark\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_function_symbol";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"FunctionDeclarationASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_symbol";
        step.args = ::nlohmann::json::parse("{\"name\":{\"kind\":\"field\",\"name\":\"IDENT\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"enclosingScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Function\"}}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_forward_decl_mark\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_parameters";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ParamDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_symbols_from_sequence";
        step.args = ::nlohmann::json::parse("{\"names\":{\"kind\":\"field\",\"name\":\"IDENTIFIERS\"},\"recordDeclIdentifiers\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Parameter\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_variables";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"VarDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_symbols_from_sequence";
        step.args = ::nlohmann::json::parse("{\"names\":{\"kind\":\"field\",\"name\":\"IDENTIFIERS\"},\"recordDeclIdentifiers\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Variable\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_const_symbol";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ConstDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_symbol";
        step.args = ::nlohmann::json::parse("{\"name\":{\"kind\":\"field\",\"name\":\"IDENT\"},\"recordDeclIdentifier\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Constant\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_labels";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"LabelDeclarationBlockASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_symbols_from_sequence";
        step.args = ::nlohmann::json::parse("{\"names\":{\"kind\":\"field\",\"name\":\"LABELS\"},\"recordDeclIdentifiers\":{\"kind\":\"literal\",\"value\":true},\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"symbolKind\":{\"kind\":\"literal\",\"value\":\"Label\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "declare_type_alias";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"TypeAliasDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "declare_type_alias";
        step.args = ::nlohmann::json::parse("{\"identField\":\"IDENT\",\"typeField\":\"TYPE\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "enum_values_collect";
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
    pass.postconditions = ::nlohmann::json::parse("[]");
    package.passes.push_back(std::move(pass));
  }

  {
    ::bucle::sem::SemanticPass pass;
    pass.name = "resolve_names";
    pass.kind = "binding";
    pass.requires = {"build_scopes", "collect_decls"};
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
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}],\"none\":[{\"args\":{\"role\":\"program_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"procedure_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"function_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"variable_declaration\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"parameter\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"const_declaration\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"label_declaration\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"field_name_declaration\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"field_name\"},\"op\":\"match_identifier_role\"},{\"args\":{\"role\":\"enum_value_declaration\"},\"op\":\"match_identifier_role\"},{\"args\":{\"fact\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"resolvedSymbol\"}},\"op\":\"if_bound\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "bind_identifier";
        step.args = ::nlohmann::json::parse("{\"scope\":{\"kind\":\"fact\",\"node\":{\"kind\":\"currentNode\"},\"table\":\"owningScope\"},\"target\":{\"kind\":\"currentNode\"}}");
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
      rule.name = "bind_builtin_procedure_call";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ProcedureCallStatementASTNode\"},\"op\":\"match_node_type\"}]}");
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
      rule.name = "bind_builtin_function_call";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"FunctionCallASTNode\"},\"op\":\"match_node_type\"}]}");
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
      rule.name = "bind_builtin_value_identifiers";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "bind_builtin_identifier";
        step.args = ::nlohmann::json::parse("{\"table\":\"valueBuiltins\"}");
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
      entry.nodeType = "FunctionDeclarationASTNode";
      entry.fields = {"IMPLEMENTATION"};
      pass.traversal.deferChildFieldsUntilAfterProcess.push_back(std::move(entry));
    }
    {
      ::bucle::sem::SemanticOperand operand;
      operand.kind = "root";
      operand.raw = ::nlohmann::json::parse("{\"kind\":\"root\"}");
      pass.traversal.roots.push_back(std::move(operand));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "type_specification_item";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"TypeSpecificationItemASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_type_from_scalar_field";
        step.args = ::nlohmann::json::parse("{\"field\":\"tname\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_pascalli_check_type_name\"}");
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
      rule.name = "fixed_string_type_specification";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"FixedStringTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_resolve_fixed_string_type\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "array_type_specification";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ArrayTypeSpecificationASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_array_type_spec";
        step.args = ::nlohmann::json::parse("{\"elementTypeField\":\"ELEMENT_TYPE\",\"highField\":\"HIGH\",\"lowField\":\"LOW\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "type_alias_resolve";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"TypeAliasDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_type_alias";
        step.args = ::nlohmann::json::parse("{\"identField\":\"IDENT\",\"typeField\":\"TYPE\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "type_section_forward_pointers";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"TypeAliasDeclarationBlockASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_pascalli_resolve_forward_pointers\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "record_type_specification";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"RecordTypeSpecificationASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_record_type_spec";
        step.args = ::nlohmann::json::parse("{\"fieldsField\":\"FIELDS\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "enum_type_specification";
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
      rule.name = "subrange_type_specification";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"SubrangeTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_subrange_type_spec";
        step.args = ::nlohmann::json::parse("{\"highField\":\"HIGH\",\"lowField\":\"LOW\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "field_access_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"FieldAccessASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_field_access_type";
        step.args = ::nlohmann::json::parse("{\"arrayVarField\":\"ARRAY_VAR\",\"callFunctionBase\":true,\"fieldNameField\":\"FIELD_NAME\",\"recordVarField\":\"RECORD_VAR\",\"roleField\":\"role\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "pointer_type_specification";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"PointerTypeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_pointer_type_spec";
        step.args = ::nlohmann::json::parse("{\"elementField\":\"ELEMENT_TYPE\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "set_type_specification";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"SetTypeSpecASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_set_type_spec";
        step.args = ::nlohmann::json::parse("{\"elementTypeField\":\"ELEMENT_TYPE\"}");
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
      rule.name = "set_element_range_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"SetElementRangeASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_pascalli_set_range_bounds\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_set_element_range_type";
        step.args = ::nlohmann::json::parse("{\"lowField\":\"LOW\"}");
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
      rule.name = "set_literal_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"SetLiteralASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "break_node_rules";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_pascalli_set_literal_elements\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_set_literal_type";
        step.args = ::nlohmann::json::parse("{\"elementsField\":\"ELEMENTS\"}");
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
      rule.name = "procedure_type_specification";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ProcedureTypeSpecASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "build_routine_type";
        step.args = ::nlohmann::json::parse("{\"identField\":\"\",\"paramBlockItemsField\":\"PARAMETERS\",\"paramItemIdentifiersField\":\"IDENTIFIERS\",\"parametersField\":\"PARAMETERS\",\"routineKind\":\"Procedure\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "function_type_specification";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"FunctionTypeSpecASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "build_routine_type";
        step.args = ::nlohmann::json::parse("{\"identField\":\"\",\"paramBlockItemsField\":\"PARAMETERS\",\"paramItemIdentifiersField\":\"IDENTIFIERS\",\"parametersField\":\"PARAMETERS\",\"returnTypeField\":\"RETURN_TYPE\",\"routineKind\":\"Function\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "deref_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DereferenceASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_deref_type";
        step.args = ::nlohmann::json::parse("{\"callFunctionBase\":true,\"ptrField\":\"POINTER\",\"roleField\":\"role\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "address_of_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"AddressOfASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_address_of_type";
        step.args = ::nlohmann::json::parse("{\"varField\":\"VARIABLE\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "nil_literal_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"NilLiteralASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_nil_literal_type";
        step.args = ::nlohmann::json::parse("{}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "new_stmt_validate";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"NewStmtASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_new_stmt";
        step.args = ::nlohmann::json::parse("{\"ptrVarField\":\"POINTER_VAR\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "validate_assignment_lhs";
        step.args = ::nlohmann::json::parse("{\"dereferenceField\":\"POINTER\",\"elementBaseField\":\"ARRAY_VAR\",\"fieldBaseField\":\"RECORD_VAR\",\"lhsField\":\"POINTER_VAR\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "dispose_stmt_validate";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"DisposeStmtASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_dispose_stmt";
        step.args = ::nlohmann::json::parse("{\"ptrVarField\":\"POINTER_VAR\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "validate_assignment_lhs";
        step.args = ::nlohmann::json::parse("{\"dereferenceField\":\"POINTER\",\"elementBaseField\":\"ARRAY_VAR\",\"fieldBaseField\":\"RECORD_VAR\",\"lhsField\":\"POINTER_VAR\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "number_literal";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"NumberASTNode\"},\"op\":\"match_node_type\"}]}");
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
      rule.name = "string_literal";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"StringASTNode\"},\"op\":\"match_node_type\"}]}");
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
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_const_literal";
        step.args = ::nlohmann::json::parse("{\"constKind\":{\"kind\":\"literal\",\"value\":\"String\"},\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"field\",\"name\":\"text\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "boolean_literal";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"BooleanASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_type";
        step.args = ::nlohmann::json::parse("{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"builtinType\",\"name\":\"boolean\"}}");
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
        step.args = ::nlohmann::json::parse("{\"constKind\":{\"kind\":\"literal\",\"value\":\"Bool\"},\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"field\",\"name\":\"value\"}}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "builtin_identifier_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_type_from_builtin_call_table";
        step.args = ::nlohmann::json::parse("{\"table\":\"builtinReturnTypes\"}");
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
        step.args = ::nlohmann::json::parse("{\"callRole\":\"variable_operand_rhs\",\"roleField\":\"role\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "array_access_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ArrayAccessASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "resolve_array_access_type";
        step.args = ::nlohmann::json::parse("{\"arrayVarField\":\"ARRAY_VAR\",\"callFunctionBase\":true,\"indexField\":\"INDEX\",\"recordVarField\":\"RECORD_VAR\",\"roleField\":\"role\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "parameter_decl_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ParamDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_resolve_set_type_for_decl\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "propagate_child_type_to_declaration";
        step.args = ::nlohmann::json::parse("{\"identifiersField\":\"IDENTIFIERS\",\"typeChildField\":\"TYPE\"}");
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
      rule.name = "variable_decl_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"VarDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_resolve_set_type_for_decl\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "propagate_child_type_to_declaration";
        step.args = ::nlohmann::json::parse("{\"identifiersField\":\"IDENTIFIERS\",\"typeChildField\":\"TYPE\"}");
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
      rule.name = "const_decl_type_and_value";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ConstDeclarationItemASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_fold_const_declaration\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "propagate_const_value";
        step.args = ::nlohmann::json::parse("{\"identField\":\"IDENT\",\"valueChildField\":\"VALUE\"}");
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
      rule.name = "procedure_decl_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ProcedureDeclarationASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_procedure_decl_type\"}");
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
      rule.name = "function_decl_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"FunctionDeclarationASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_function_decl_type\"}");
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
      rule.name = "unary_operator_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"UnaryOperatorASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_resolve_unary_operator_type\"}");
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
      rule.name = "binary_operator_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"BinaryOperatorASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_resolve_binary_operator_type\"}");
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
      rule.name = "function_call_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"FunctionCallASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_pascalli_char_literal_arguments\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_type_from_callee_return_type";
        step.args = ::nlohmann::json::parse("{\"calleeField\":\"CALLEE\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_type_from_builtin_call_table";
        step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGUMENTS\",\"table\":\"builtinReturnTypes\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_pascalli_proc_call_type\"}");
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
      rule.name = "procedure_call_statement_type";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ProcedureCallStatementASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_type";
        step.args = ::nlohmann::json::parse("{\"target\":{\"kind\":\"currentNode\"},\"value\":{\"kind\":\"builtinType\",\"name\":\"void\"}}");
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
      rule.name = "assignment_lhs_mutability";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"AssignmentStatementASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "validate_assignment_lhs";
        step.args = ::nlohmann::json::parse("{\"dereferenceField\":\"POINTER\",\"elementBaseField\":\"ARRAY_VAR\",\"fieldBaseField\":\"RECORD_VAR\",\"lhsField\":\"LHS\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    pass.postconditions = ::nlohmann::json::parse("[]");
    package.passes.push_back(std::move(pass));
  }

  {
    ::bucle::sem::SemanticPass pass;
    pass.name = "validate_contracts";
    pass.kind = "validation";
    pass.requires = {"resolve_types"};
    pass.reads = {"resolvedSymbol", "resolvedCall", "resolvedType", "valueCategory"};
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
      rule.name = "validate_function_call";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"FunctionCallASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_type_from_callee_return_type";
        step.args = ::nlohmann::json::parse("{\"calleeField\":\"CALLEE\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "set_type_from_builtin_call_table";
        step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGUMENTS\",\"table\":\"builtinReturnTypes\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_pascalli_char_literal_arguments\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "validate_call_arguments";
        step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGUMENTS\",\"calleeField\":\"CALLEE\",\"dereferenceField\":\"POINTER\",\"diagnoseArity\":true,\"elementBaseField\":\"ARRAY_VAR\",\"fieldBaseField\":\"RECORD_VAR\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_validate_fixed_string_call\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_pascalli_proc_call_validate\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "validate_procedure_call";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ProcedureCallStatementASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_pascalli_char_literal_arguments\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "validate_call_arguments";
        step.args = ::nlohmann::json::parse("{\"argumentsField\":\"ARGUMENTS\",\"calleeField\":\"CALLEE\",\"dereferenceField\":\"POINTER\",\"diagnoseArity\":true,\"elementBaseField\":\"ARRAY_VAR\",\"fieldBaseField\":\"RECORD_VAR\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "validate_callee_is_procedure";
        step.args = ::nlohmann::json::parse("{\"calleeField\":\"CALLEE\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_validate_fixed_string_call\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "validate_case_labels";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"CaseStatementASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_pascalli_validate_case_labels\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "validate_for_bounds";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"ForStatementASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_pascalli_validate_for_bounds\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "validate_assignment";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"AssignmentStatementASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_validate_assignment\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    {
      ::bucle::sem::SemanticRule rule;
      rule.name = "validate_identifier";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_pascalli_check_unknown_identifier\"}");
        rule.steps.push_back(std::move(step));
      }
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_pascalli_check_redeclaration\"}");
        rule.steps.push_back(std::move(step));
      }
      pass.rules.push_back(std::move(rule));
    }
    pass.postconditions = ::nlohmann::json::parse("[]");
    package.passes.push_back(std::move(pass));
  }

  {
    ::bucle::sem::SemanticPass pass;
    pass.name = "validate_function_names";
    pass.kind = "validation";
    pass.requires = {"validate_contracts"};
    pass.reads = {"resolvedSymbol", "resolvedType", "owningScope"};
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
      rule.name = "validate_function_name_arguments";
      rule.match = ::nlohmann::json::parse("{\"all\":[{\"args\":{\"nodeType\":\"IdentifierASTNode\"},\"op\":\"match_node_type\"}]}");
      rule.control = "continue";
      {
        ::bucle::sem::SemanticInstruction step;
        step.op = "hook_call";
        step.args = ::nlohmann::json::parse("{\"fn\":\"hook_pascalli_check_function_name_arguments\"}");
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

const ::bucle::sem::SemanticPackage& get_pascalli_semantic_package() {
  static const ::bucle::sem::SemanticPackage package = build_package();
  return package;
}

} // namespace bucle::langs::pascalli::sem
