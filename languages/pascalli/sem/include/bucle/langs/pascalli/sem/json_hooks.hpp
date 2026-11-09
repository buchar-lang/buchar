// =============================================
// File: languages\pascalli\sem\include\bucle\langs\pascalli\sem\json_hooks.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
//
// Language-specific semantic hook functions called from generated passes.cpp.
// These hooks express logic that cannot be captured by parametric sem opcodes alone.

#ifndef BUCLE_LANGS_PASCALLI_SEM_JSON_HOOKS_HPP
#define BUCLE_LANGS_PASCALLI_SEM_JSON_HOOKS_HPP

#include <bucle/compiler/sem/ops/sem_op_state.hpp>

namespace bucle { namespace ast { class BaseASTNode; } }

namespace bucle::sem {
struct ConstValue;
struct Context;
struct Scope;
}

namespace bucle::langs::pascalli::sem {

void registerPascalliSemExtensions();

// Evaluates the scalar constant-expression subset accepted for PASCALLI const
// declarations. When scope is non-null, unresolved identifier nodes are looked
// up there; this is how unanalyzed imported-unit declarations reuse the same
// evaluator as the normal semantic pass.
bool evaluateConstExpression(const ::bucle::ast::BaseASTNode* node,
                             const ::bucle::sem::Context& sem,
                             const ::bucle::sem::Scope* scope,
                             ::bucle::sem::ConstValue& result);

// Folds one const declaration's VALUE child before propagate_const_value copies
// the result onto its declared identifier.
void hook_fold_const_declaration(::bucle::sem::SemOpState& _s);

// Pre-resolves set type for declaration items whose TYPE child is a set-type
// specification. Called before propagate_child_type_to_declaration so that the
// resolved set type is available for propagation.
void hook_resolve_set_type_for_decl(::bucle::sem::SemOpState& _s);

// Resolves `string[N]` through the generic fixed-string type interner.
void hook_resolve_fixed_string_type(::bucle::sem::SemOpState& _s);

// Resolves binary operator type: checks set-specific operators first (in, +, *, -
// on set operands) and the string ones (=, <> and + on string, string[N] and
// char operands), and falls back to the general binaryOperatorTyping table when
// neither matches. Refuses arithmetic on a char or an enumeration value, and
// a set operand whose base does not match the other side.
void hook_resolve_binary_operator_type(::bucle::sem::SemOpState& _s);

// Resolves unary operator type and diagnoses an unsupported operand before
// lowering.
void hook_resolve_unary_operator_type(::bucle::sem::SemOpState& _s);

// Validates PASCALLI assignment compatibility after routine signatures and all
// expression types are available. This includes function-result assignment and
// fixed-string capacity checks.
void hook_validate_assignment(::bucle::sem::SemOpState& _s);

// Validates string built-ins and fixed-string routine arguments.
void hook_validate_fixed_string_call(::bucle::sem::SemOpState& _s);

// Marks a procedure or function declaration as a forward declaration by setting
// Symbol::isForward on the declared symbol. Called after declare_symbol in the
// collect_decls pass; no-op when the declaration is not a forward declaration.
void hook_forward_decl_mark(::bucle::sem::SemOpState& _s);

// Resolves the type of a procedure declaration, including forward-declaration
// validation. Combines the pre-type-save, impl_sem_build_routine_type call, and
// post-match-check that cannot be expressed as separate sequential JSON steps.
void hook_procedure_decl_type(::bucle::sem::SemOpState& _s);

// Same as hook_procedure_decl_type but for function declarations (adds return type).
void hook_function_decl_type(::bucle::sem::SemOpState& _s);

// BUCHAR/1-43 - the child-process surface over BUCLE/SYSTEM. Two hooks: one
// declares `TProcStatus`, its eight values and the `TProcessResult` record at a
// program or unit root, and one types and validates `ExecuteProcess(path,
// arg...)` and `CaptureProcess(path, arg...)`.
//
// There is no handle and no member hook. DG-1-43-A settled that a finished
// child is not a thing a program holds: by the time a caller can observe
// anything, the process has exited and every operating-system handle is closed,
// so the capture is consumed inside the call and what comes back is a record of
// plain values.
void hook_pascalli_declare_proc_names(::bucle::sem::SemOpState& _s);
void hook_pascalli_proc_call_type(::bucle::sem::SemOpState& _s);
void hook_pascalli_proc_call_validate(::bucle::sem::SemOpState& _s);

// PASCALLI/CHAR-LITERAL - a one-character string literal is a `char` wherever
// a char or an ordinal is expected, and every ordinal position is checked
// against its type. The literal is retyped, not converted; lowering reads the
// resolved type and emits the byte. Assignment, comparison and `in` retype in
// the hooks above; these cover a call's arguments, a set constructor's
// elements and ranges, case labels and `for` bounds.
void hook_pascalli_char_literal_arguments(::bucle::sem::SemOpState& _s);
void hook_pascalli_set_range_bounds(::bucle::sem::SemOpState& _s);
void hook_pascalli_set_literal_elements(::bucle::sem::SemOpState& _s);
void hook_pascalli_validate_case_labels(::bucle::sem::SemOpState& _s);
void hook_pascalli_validate_for_bounds(::bucle::sem::SemOpState& _s);
// PASCALLI/SEM-FIX-3 - reports an identifier no declaration reaches, in any
// position that looks a name up: a value, a subscript, field or pointer base, an
// assignment target, a callee and a loop variable. A label needs no declaration.
void hook_pascalli_check_unknown_identifier(::bucle::sem::SemOpState& _s);

// PASCALLI/SEM-FIX-3 - reports a name declared twice in one scope, of any kind.
// A routine heading (interface or forward) followed by its one definition is a
// single declaration.
void hook_pascalli_check_redeclaration(::bucle::sem::SemOpState& _s);

// PASCALLI/LOWER-FIX-2 - reports a function that takes arguments named without
// them, as a value or a pointer base, outside its own body and wherever no
// function value is expected.
void hook_pascalli_check_function_name_arguments(::bucle::sem::SemOpState& _s);

// PASCALLI/SEM-FIX-5 - reports a type name that names no type where it is
// written: an unknown name, a name of another kind, and a type used before its
// declaration. An alias whose own type failed is not reported again.
void hook_pascalli_check_type_name(::bucle::sem::SemOpState& _s);

// PASCALLI/LOWER-FIX-8 - gives each pointer type in a resolved type section
// the target declared after it in that section.
void hook_pascalli_resolve_forward_pointers(::bucle::sem::SemOpState& _s);

} // namespace bucle::langs::pascalli::sem

#endif // BUCLE_LANGS_PASCALLI_SEM_JSON_HOOKS_HPP
