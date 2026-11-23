// =============================================
// File: languages\buchar\lowering\include\bucle\langs\buchar\lowering\lower_ops.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_LOWER_OPS_HPP
#define LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_LOWER_OPS_HPP

#include <bucle/langs/buchar/lowering/context.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <string>
#include <vector>

namespace bucle::langs::buchar::lowering::ops {

// Lower the top-level program:
//   - Emits a main() function that returns i64 0.
//   - Calls runtimeInitFns (zero-arg void) at entry.
//   - Iterates declsField (SequenceItemASTNode ITEM/NEXT chain) and lowers each
//     top-level declaration as a statement inside main().
void impl_buchar_lower_program(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& declsField,
    const std::vector<std::string>& runtimeInitFns);

// Lower a let or var value declaration:
//   - Resolves the BIR type from the TYPE child's sem type.
//   - Allocates a named slot (alloca) in the entry block.
//   - If VALUE child is present, lowers it and stores the result.
void impl_buchar_lower_value_decl(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& nameField,
    const std::string& typeField,
    const std::string& valueField);

void impl_buchar_lower_grouped_value_decl(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& namesField,
    const std::string& typeField,
    const std::string& valuesField);

// Lower a def function declaration:
//   - Creates a BIR function with parameter types and return type.
//   - Allocates alloca slots for parameters.
//   - Lowers the body statement list.
//   - Emits a default return if body has no explicit return.
void impl_buchar_lower_def_fn(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& nameField,
    const std::string& paramsField,
    const std::string& returnTypeField,
    const std::string& bodyField);

// Lower a return statement: evaluates VALUE and emits a BIR return instruction.
void impl_buchar_lower_return(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& valueField);

// Lower a StmtItemASTNode sequence (STMT/NEXT chain):
//   Iterates the NEXT chain, lowering each STMT child as a statement.
void impl_buchar_lower_stmt_sequence(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& stmtField,
    const std::string& nextField);

// Lower a SequenceItemASTNode (ITEM/NEXT chain) as declarations:
//   Used for the top-level DECLS sequence in ProgramASTNode.
void impl_buchar_lower_seq_item_decl(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& itemField,
    const std::string& nextField);

// No-op lowering for compile-time-only declarations (basedim, dim,
// ExpressionDeclASTNode in BUCHAR-2). Produces no BIR.
void impl_buchar_lower_noop(
    Context& C,
    const ::bucle::ast::BaseASTNode& node);

// Lower UsingDeclASTNode: lower BODY, no scope boundary emitted.
void impl_buchar_lower_using(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& bodyField);

// Lower WithASTNode (5-7): lower each reused-LetValueDeclASTNode binding in
// BINDINGS, then BODY. The block scope is created in sem (with_block_scope).
void impl_buchar_lower_with(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& bindingsField,
    const std::string& bodyField);

// Lower RebaseDeclASTNode: shadow variables, BODY, restore.
void impl_buchar_lower_rebase(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& bodyField);

// Lower ShowDeclASTNode: shadow variables with converted values, BODY; no back-conversion.
void impl_buchar_lower_show(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& bodyField);

// WhileASTNode (BUCHAR/6-3): the core while loop, with the dynarray headers its
// body cannot change read once on entry.
void impl_buchar_lower_while(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& conditionField,
    const std::string& bodyField);

// ForASTNode: lower either integer range iteration or collection foreach using
// semantic IterationInfo. Ordinary collection loops borrow original element
// storage; sparse stored-entry iteration copies each value.
void impl_buchar_lower_for_in(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& varField,
    const std::string& rangeField,
    const std::string& bodyField);

// Tuple literal: alloca a struct, store each element, produce the struct value.
void impl_buchar_lower_tuple_literal(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& elemsField);

// List constructor `list[T]( … )`: alloca an empty ARC list, append each
// positional element, produce the list pointer (BUCHAR-5-4).
void impl_buchar_lower_list_construct(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField);

void impl_buchar_lower_set_construct(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField);

void impl_buchar_lower_assoc_construct(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField);

// BUCHAR/5-8a: `sparsematrix[T, n, m](k)` — finalisation of a COO `sparsearray`
// into CSR. With no argument it is the empty-matrix form, identical to a plain
// declaration.
void impl_buchar_lower_sparsematrix_construct(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField);

// BUCHAR/5-18 collection conversion constructors. `array[T, d…](src)` fills an
// inline target buffer (exposed via C.addr[node]); `dynarray[T, d…](src)` fills a
// shaped owned dynarray (exposed via C.val[node]). Both flatten the source
// row-major with a runtime length guard for dynamic-length sources.
void impl_buchar_lower_array_construct(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField);

void impl_buchar_lower_dynarray_construct(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField);

// BUCHAR/5-23: `view[T, s1…sM](src)` — build a non-owning rank-N strided
// descriptor over an array/dynarray's storage. Allocates no elements.
void impl_buchar_lower_view_construct(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField);

// BUCHAR/1-37: `string[a..b](s)` — a closed byte range of a `string` or a
// fixed-capacity string, copied into a new owned ARC string. An omitted bound
// is 0 or `len - 1`; the runtime traps on a bound outside the string.
void impl_buchar_lower_string_slice(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& specsField,
    const std::string& sourceField);

// Tuple unpack assignment/declaration: extract struct fields into target slots.
void impl_buchar_lower_tuple_unpack(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& targetsField,
    const std::string& valueField);

// Augmented assignment: TARGET OP= VALUE (+=, -=, *=, /=, %=).
// Loads the current value of TARGET, applies the binary operator, stores back.
//
// BUCHAR/5-34 (S2): a target the scalar read-modify-write cannot express - a
// string, a fixed string, a linear-algebra collection - takes the same route its
// binary spelling takes, so the two cannot disagree. That route needs the
// assignment engine's Tier-B runtime names, which is why this op carries the
// same collection-clone table impl_buchar_lower_assign does. The concatenation
// itself needs none: the view kernel it calls is core's, like every other
// string kernel BUCHAR names.
void impl_buchar_lower_aug_assign(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& opField,
    const std::string& targetField,
    const std::string& valueField,
    const std::string& setFillRangeFn,
    const std::vector<std::pair<std::string, std::string>>& collectionCloneFns);

// BUCHAR/1-1: `ref <lvalue>` — sets C.val[node] to the operand's storage
// address (the reference value). `ref` of a reference yields the same held
// address.
void impl_buchar_lower_ref_expr(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& operandField);

// BUCHAR/1-1: assignment with `ref[T]` target awareness — write-through (RHS of
// type T) or rebind (RHS `ref …`); non-reference targets forward to the generic
// core assignment. Shares impl_lower_assign's parameter list.
void impl_buchar_lower_assign(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& lhsField,
    const std::string& rhsField,
    const std::string& setFillRangeFn,
    const std::vector<std::pair<std::string, std::string>>& collectionCloneFns);

// Subscript indexing a[i] for StaticArray. Sets C.addr[node] = GEP address
// and C.val[node] = loaded element value.
void impl_buchar_lower_subscript(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& objectField,
    const std::string& indexField);

// Subscript a value whose symbol is resolved on `node` itself (qualified module
// member syntax folds the member and its brackets into one AST node).
void impl_buchar_lower_resolved_subscript(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& indexField);

// MemberExprASTNode: StaticArray rank/dimensions; Record field GEP+load.
// `builtinFns`/`pureFns` are the math-builtin runtime names a qualified call of
// an imported `expr` needs to expand its body (BUCHAR/3-28, DG-3-28-A). Both
// default to empty so an engine generated before the step carried them still
// builds the generator that regenerates it.
void impl_buchar_lower_member_expr(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& objectField,
    const std::string& memberField,
    const std::vector<std::pair<std::string, std::string>>& builtinFns = {},
    const std::vector<std::string>& pureFns = {});

void impl_buchar_lower_match(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& valueField,
    const std::string& itemsField,
    const std::string& selectorsField,
    const std::string& bodyField,
    const std::string& otherwiseField);

// CallASTNode: detects record constructors (TypeName callee) and dispatches
// to record struct initialization; otherwise falls through to impl_emit_call.
void impl_buchar_lower_call(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& calleeField,
    const std::string& argumentsField,
    const std::vector<std::pair<std::string, std::string>>& builtinFns,
    const std::vector<std::string>& pureFns = {});

// BinaryOpASTNode: emits a field-by-field compare chain for `record == record`
// / `record != record` (operands are the same record type); otherwise forwards
// every argument unchanged to the generic impl_emit_binary_op. Shares its
// signature so the JSON node mapping carries identical string arguments.
void impl_buchar_lower_binary_op(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& operField,
    const std::string& lhsField,
    const std::string& rhsField,
    const std::string& stringConcatFn,
    const std::string& stringEqFn);

// UnaryOpASTNode: negates a complex operand componentwise; otherwise forwards
// unchanged to the generic impl_emit_unary_op. Shares its signature so the JSON
// node mapping carries identical string arguments. Tier C because the generic
// op selects `sub_i64` or `sub_f64` from the result kind, and a { f64, f64 }
// pair is neither (BUCHAR/1-3C).
void impl_buchar_lower_unary_op(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& operField,
    const std::string& operandField);

// IdentifierASTNode: emits compile-time constants for Pi, Euler, and the imaginary unit I
// built-in identifiers; otherwise delegates to impl_load_symbol_value.
void impl_buchar_lower_identifier(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& roleField,
    const std::string& addrRole,
    const std::vector<std::pair<::bucle::sem::BuiltinKind, std::string>>& inputFns);

} // namespace bucle::langs::buchar::lowering::ops

#endif // LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_LOWER_OPS_HPP
