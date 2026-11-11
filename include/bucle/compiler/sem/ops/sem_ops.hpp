// =============================================
// File: include/bucle/compiler/sem/ops/sem_ops.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_OPS_SEM_OPS_HPP
#define BUCLE_SEM_OPS_SEM_OPS_HPP

#include <bucle/compiler/sem/ops/sem_op_state.hpp>
#include <bucle/compiler/sem/builtin.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/scope.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/sem/type.hpp>

#include <string>

namespace bucle::sem::ops {

// All impl_sem_* functions share the same contract:
//   - SemOpState& s — shared execution context (sem, package, currentNode, enclosingScope)
//   - opcode-specific resolved values — enums, field names, or literal values extracted
//     from the JSON contract at gen-time (hardcoded path) or at runtime (interpreter path)
//
// Single source of truth for what each semantic opcode does.
// Both the dynamic interpreter and the compiled-in ASTPass call these.

// ---- Scope opcodes ----

void impl_sem_create_scope(SemOpState& s, ScopeKind kind, const Scope* parent);

void impl_sem_set_owning_scope(SemOpState& s);

// Create a fresh Block scope owned by a *child* node of the current node (the
// AST node in field `childField`), and register it as that child's owning scope
// so the shared build-scopes walk descends into the child under the new scope.
// The parent is the current node's own scope when it has one (e.g. an `if`/
// `match` construct scope kept as an empty parent), else the enclosing scope
// (e.g. a `case` arm, whose enclosing scope is the match scope). A no-op when
// the child field is absent (e.g. an `if` with no `else`). Used to give each
// branch/arm body its own scope so its locals live and die there.
void impl_sem_create_child_block_scope(SemOpState& s, const std::string& childField);

// ---- Symbol declaration opcodes ----

// nameField: AST field name that holds the identifier child node.
// scope: caller-resolved scope pointer (enclosingScope or owningScope lookup).
// record: whether to write the decl node into sem.resolvedSymbol.
// overrideMutable: when non-null, overrides the kind-derived isMutable flag.
void impl_sem_declare_symbol(SemOpState& s,
                              const std::string& nameField,
                              SymbolKind kind,
                              const Scope* scope,
                              bool record,
                              const bool* overrideMutable = nullptr);

// namesField: AST field name of the linked-list head of identifier nodes.
void impl_sem_declare_symbols_from_sequence(SemOpState& s,
                                            const std::string& namesField,
                                            SymbolKind kind,
                                            const Scope* scope,
                                            bool record);

// ---- Identifier binding opcodes ----

// scope: caller-resolved scope pointer (usually owningScope of currentNode).
void impl_sem_bind_identifier(SemOpState& s, const Scope* scope);

// calleeField: AST field name of the callee child node.
void impl_sem_bind_builtin(SemOpState& s,
                            const std::string& calleeField,
                            bool onlyIfNoResolvedSymbol);

// ---- Type resolution opcodes ----

void impl_sem_set_type(SemOpState& s, const std::string& typeName);

// symbolNodeField: AST field name of the node whose resolvedSymbol gives the type.
void impl_sem_set_type_from_symbol(SemOpState& s, const std::string& symbolNodeField);

// field: scalar AST field whose text value is the type name.
void impl_sem_set_type_from_scalar_field(SemOpState& s, const std::string& field);

void impl_sem_set_value_category(SemOpState& s, ValueCategory category);

// constKind: the literal kind (Int, Real, String, Bool).
// valueField: AST field name holding the literal value.
void impl_sem_set_const_literal(SemOpState& s,
                                 ConstValue::Kind constKind,
                                 const std::string& valueField);

// valueField: AST field name holding the numeric value (double).
void impl_sem_infer_number_type_and_const(SemOpState& s, const std::string& valueField);

// callRole: when non-empty, a variable or parameter of a parameterless function
// type whose node's roleField reads callRole is typed as its result - a
// language whose bare name of such a value calls it opts in here.
void impl_sem_set_type_and_category_from_symbol(SemOpState& s,
                                                const std::string& roleField = {},
                                                const std::string& callRole = {});

// ---- Propagation opcodes ----

void impl_sem_propagate_child_type_to_declaration(SemOpState& s,
                                                   const std::string& typeChildField,
                                                   const std::string& identifiersField);

void impl_sem_propagate_const_value(SemOpState& s,
                                     const std::string& identField,
                                     const std::string& valueChildField);

// ---- Routine type opcodes ----

// routineKind: "Procedure" or "Function".
// returnTypeField: empty for procedures.
void impl_sem_build_routine_type(SemOpState& s,
                                  const std::string& routineKind,
                                  const std::string& paramsField,
                                  const std::string& itemsField,
                                  const std::string& itemIdField,
                                  const std::string& identField,
                                  const std::string& returnTypeField);

void impl_sem_set_type_from_callee_return_type(SemOpState& s,
                                                const std::string& calleeField);

// calleeField: AST field name of the callee child.
// argumentsField: AST field name of the argument sequence head.
// argumentItemField: field name inside each arg-list node that holds the argument
//   expression; "ITEM" (default, PASCALLI convention) or "VALUE" (BUCHAR convention).
// For each argument position i where paramModes[i] is Var or Out, verifies the
// argument node has LValue category; marks argument as error-typed if not.
// allowNumericWidening: when true, a by-value numeric argument may fill a wider
//   numeric parameter without an explicit conversion (integer -> real, and
//   between integer widths); narrowing stays an error. Off by default, so a
//   language that requires exact numeric types is unaffected. It is a property
//   of the language's assignability rule, not of any particular language.
// diagnoseArity: when true, reports a source-located diagnostic when the actual
//   and formal argument counts differ. Off by default for languages that own a
//   more specific arity diagnostic in a language hook.
// elementBaseField / fieldBaseField / dereferenceField: AST field names of a
//   subscript's base, a field selection's base and a dereference's pointer.
//   When given, a var/out argument that is a selector chain reaching a mutable
//   variable's storage, or a dereference, is a variable too - a string's
//   character among them, which lowering passes by copy-in/copy-out; a chain
//   rooted in a call's result is not. Empty skips it.
void impl_sem_validate_call_arguments(SemOpState& s,
                                       const std::string& calleeField,
                                       const std::string& argumentsField,
                                       const std::string& argumentItemField = "ITEM",
                                       bool allowNumericWidening = false,
                                       bool diagnoseArity = false,
                                       const std::string& elementBaseField = "",
                                       const std::string& fieldBaseField = "",
                                       const std::string& dereferenceField = "");

// lhsField: AST field name of the assignment left-hand-side child.
// If the LHS symbol has paramMode == Const, emits a diagnostic and marks as error.
// elementBaseField / fieldBaseField / dereferenceField: as for
//   impl_sem_validate_call_arguments. When given, an element or a field reached
//   from a const parameter without crossing a dereference is refused too, at
//   the parameter's name. Empty skips it.
void impl_sem_validate_assignment_lhs(SemOpState& s, const std::string& lhsField,
                                      const std::string& elementBaseField = "",
                                      const std::string& fieldBaseField = "",
                                      const std::string& dereferenceField = "");

// Checks that the RHS type is assignment-compatible with the LHS declared type.
// In Pascalli: integer←real is forbidden (lossy narrowing requires explicit conversion).
// lhsField / rhsField: AST field names of the LHS and RHS children.
void impl_sem_validate_assignment_types(SemOpState& s,
                                         const std::string& lhsField,
                                         const std::string& rhsField);

// collect_decls pass: registers the alias name as a TypeName symbol (declaredType=nullptr).
// identField: field name of the alias identifier child.
// typeField:  ignored (present for opcode symmetry with resolve_type_alias).
void impl_sem_declare_type_alias(SemOpState& s,
                                  const std::string& identField,
                                  const std::string& typeField);

// resolve_types pass (post-order): fills in declaredType from resolvedType[TYPE_child].
// Must run after array/scalar type specs are resolved so resolvedType[TYPE_child] is set.
// identField: field name of the alias identifier child.
// typeField:  field name of the type-spec child (ArrayTypeSpec or TypeSpecificationItem).
void impl_sem_resolve_type_alias(SemOpState& s,
                                  const std::string& identField,
                                  const std::string& typeField);

// calleeField: AST field name of the callee identifier child.
// Verifies the callee resolves to a Procedure, Function, or Builtin symbol.
// Emits a diagnostic and marks the call node as error-typed for any other kind.
void impl_sem_validate_callee_is_procedure(SemOpState& s, const std::string& calleeField);

// tableName: JSON table mapping BuiltinKind name → return type name.
// argumentsField: AST field for the argument list (needed for "arg0" passthrough type).
// When the table value is "arg0", the return type is copied from the first argument.
// No-op if the current node has no resolvedCall builtin entry.
void impl_sem_set_type_from_builtin_call_table(SemOpState& s,
                                               const std::string& tableName,
                                               const std::string& argumentsField = {});

// ---- Operator typing opcodes ----

// operatorField / operandField: AST field names.
// tableName: lookup table name in package.tables.
void impl_sem_apply_unary_operator_typing(SemOpState& s,
                                           const std::string& operatorField,
                                           const std::string& operandField,
                                           const std::string& tableName);

void impl_sem_apply_binary_operator_typing(SemOpState& s,
                                            const std::string& operatorField,
                                            const std::string& lhsField,
                                            const std::string& rhsField,
                                            const std::string& tableName);

// ---- Builtin table opcodes ----

void impl_sem_bind_builtin_identifier(SemOpState& s, const std::string& tableName);

// ---- Array type opcodes ----

void impl_sem_resolve_array_type_spec(SemOpState& s,
                                       const std::string& lowField,
                                       const std::string& highField,
                                       const std::string& elemField);

// indexField: when non-empty, the subscript is checked - an integer index and
// an indexable base (an array, or a string of either kind, whose element is
// `char`) - with a located diagnostic for each violation.
// callFunctionBase: a parameterless function, or a variable or parameter of a
// parameterless function type, named as the base outside the function's own
// body is called and its result indexed; the base is bound in resolvedCall.
// recordVarField: the base field of a field-access link, so the check that
// refuses a store into a call's result crosses a chain mixing both kinds.
void impl_sem_resolve_array_access_type(SemOpState& s,
                                         const std::string& varField,
                                         const std::string& roleField,
                                         const std::string& indexField = {},
                                         bool callFunctionBase = false,
                                         const std::string& recordVarField = {});

// ---- Record type opcodes ----

// fieldsField: AST field holding the SequenceItem chain of FieldDeclarationItemASTNodes.
// Runs post-order; TYPE children are already resolved at this point.
void impl_sem_resolve_record_type_spec(SemOpState& s, const std::string& fieldsField);

// varField: AST field of the record-typed sub-expression (symbol or inner FieldAccessASTNode).
// fieldNameField: AST field of the identifier naming the field being accessed.
// roleField: scalar AST field whose value distinguishes LHS / RHS contexts.
// A function base names its result inside its own body. callFunctionBase and
// arrayVarField mirror impl_sem_resolve_array_access_type's callFunctionBase
// and recordVarField.
void impl_sem_resolve_field_access_type(SemOpState& s,
                                         const std::string& varField,
                                         const std::string& fieldNameField,
                                         const std::string& roleField,
                                         bool callFunctionBase = false,
                                         const std::string& arrayVarField = {});

// ---- Enum type opcodes ----

// valuesField: AST field of the SequenceItem chain of EnumValueASTNodes.
// Runs preorder in collect_decls; registers each value name as SymbolKind::Constant
// in the enclosing scope so resolve_names can bind uses.
void impl_sem_declare_enum_values(SemOpState& s, const std::string& valuesField);

// valuesField: AST field of the SequenceItem chain of EnumValueASTNodes.
// Runs post-order in resolve_types; creates TypeKind::Enum; fills declaredType
// and constValue (ordinal) on each value's registered symbol.
void impl_sem_resolve_enum_type_spec(SemOpState& s, const std::string& valuesField);

// ---- Subrange type opcodes ----

// lowField/highField: AST fields holding NumberASTNode children (integer bounds).
// Runs post-order in resolve_types; creates TypeKind::Subrange with integer base.
void impl_sem_resolve_subrange_type_spec(SemOpState& s,
                                          const std::string& lowField,
                                          const std::string& highField);

// ---- Set type opcodes ----

// elementTypeField: AST field of the base-type child (already resolved post-order).
// Reads the element type's ordinal bounds and creates TypeKind::Set via ensureSetType.
// Char → 0..255; Boolean/Byte → 0..255/0..1; Enum → 0..N-1; Subrange → its bounds;
// Integer and others → 0..255 (safe fallback — full integer sets are impractical).
void impl_sem_resolve_set_type_spec(SemOpState& s, const std::string& elementTypeField);

// elementsField: AST field of the ELEMENTS sequence child (ITEM/NEXT linked list).
// Infers the Set type from the first element's resolved type and creates TypeKind::Set.
// Empty literals (null ELEMENTS) resolve to error type.
void impl_sem_resolve_set_literal_type(SemOpState& s, const std::string& elementsField);

// lowField: AST field of the low-bound expression child (already resolved post-order).
// Sets the range node's type to the LOW child's resolved type (the base ordinal type).
void impl_sem_resolve_set_element_range_type(SemOpState& s, const std::string& lowField);

// ---- Pointer type opcodes ----

// elementField: AST field of the pointee type-spec child (already resolved post-order).
void impl_sem_resolve_pointer_type_spec(SemOpState& s, const std::string& elementField);

// ptrField: AST field of the pointer sub-expression (symbol or inner DereferenceASTNode).
// roleField: scalar whose value is "deref_lhs" or "deref_rhs".
// A function operand names its result. callFunctionBase: a variable or
// parameter of a parameterless function type is called and its result
// dereferenced; the operand is typed as that result, so lowering calls it.
void impl_sem_resolve_deref_type(SemOpState& s,
                                  const std::string& ptrField,
                                  const std::string& roleField,
                                  bool callFunctionBase = false);

// varField: AST field of the variable whose address is taken.
void impl_sem_resolve_address_of_type(SemOpState& s, const std::string& varField);

// Sets the nil literal's resolved type to a pointer-to-void sentinel.
void impl_sem_resolve_nil_literal_type(SemOpState& s);

// Validates that the POINTER_VAR child has a declared pointer type.
void impl_sem_resolve_new_stmt(SemOpState& s, const std::string& ptrVarField);
void impl_sem_resolve_dispose_stmt(SemOpState& s, const std::string& ptrVarField);

} // namespace bucle::sem::ops

#endif // BUCLE_SEM_OPS_SEM_OPS_HPP
