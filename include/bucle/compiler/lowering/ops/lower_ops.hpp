// =============================================
// File: include/bucle/compiler/lowering/ops/lower_ops.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LOWERING_OPS_LOWER_OPS_HPP
#define BUCLE_LOWERING_OPS_LOWER_OPS_HPP

#include <bucle/compiler/lowering/context.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/sem/builtin.hpp>

#include <string>
#include <utility>
#include <vector>

namespace bucle::lower::ops {

// All impl_* functions share the same contract:
//   - LoweringContext& C  — shared working state (BIR builder, sem facts, slots)
//   - const BaseASTNode& node — the AST node being lowered
//   - opcode-specific field names / literal values — resolved from the JSON
//     contract at gen-time (hardcoded path) or at runtime (interpreter path)
//
// This is the single source of truth for what each lowering opcode does.
// Both the dynamic interpreter and the compiled-in GeneratedLowerer call these.

// ---- Expression opcodes ----

// fieldName non-empty: reads node.getFieldStr(fieldName) to obtain the string.
// fieldName empty: uses literalValue directly.
void impl_emit_const_cstr(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& fieldName,
                          const std::string& literalValue);

// fieldName non-empty: reads node.getFieldStr(fieldName), treats "true"/"1" as true.
// fieldName empty: uses literalValue directly.
void impl_emit_const_i1(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& fieldName,
                        bool literalValue);

void impl_emit_number_const(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& valueField);

// inputFns: (BuiltinKind, runtime-function-name) pairs for builtin value identifiers.
void impl_load_symbol_value(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& roleField,
                            const std::string& addrRole,
                            const std::vector<std::pair<::bucle::sem::BuiltinKind,
                                                        std::string>>& inputFns);

void impl_emit_unary_op(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& operField,
                        const std::string& operandField);

void impl_emit_binary_op(LoweringContext& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& operField,
                         const std::string& lhsField,
                         const std::string& rhsField);

void impl_emit_call(LoweringContext& C,
                    const ::bucle::ast::BaseASTNode& node,
                    const std::string& calleeField,
                    const std::string& argumentsField);

void impl_lower_array_access(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& varField,
                             const std::string& indexField,
                             const std::string& roleField);

void impl_lower_field_access(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& varField,
                             const std::string& fieldNameField,
                             const std::string& roleField);

// ptrField: AST field of the pointer identifier child (role=pointer_base).
// roleField: scalar whose value is "deref_lhs" or "deref_rhs".
// deref_rhs: loads pointee value into C.val[node].
// deref_lhs: stores pointer value as C.addr[node] for use by lower_assign.
void impl_lower_deref(LoweringContext& C,
                      const ::bucle::ast::BaseASTNode& node,
                      const std::string& ptrField,
                      const std::string& roleField);

// varField: AST field of the variable identifier whose address is taken.
// Stores the alloca slot address into C.val[node].
void impl_lower_address_of(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& varField);

// Emits a null pointer constant into C.val[node].
void impl_lower_nil(LoweringContext& C,
                    const ::bucle::ast::BaseASTNode& node);

// Allocates a [W x i64] word array, zeros it, and sets bits for each element.
// elementsField: AST field holding the ELEMENTS sequence (ITEM/NEXT chain).
// Plain elements set one bit; SetElementRangeASTNode elements call pascal_set_fill_range.
// Children are assumed already evaluated post-order; C.val is read, not lowerExprCallback.
void impl_lower_set_literal(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& elementsField);

// ---- Statement opcodes ----

void impl_lower_assign(LoweringContext& C,
                       const ::bucle::ast::BaseASTNode& node,
                       const std::string& lhsField,
                       const std::string& rhsField);

void impl_lower_sequence_stmts(LoweringContext& C,
                               const ::bucle::ast::BaseASTNode& node,
                               const std::string& sequenceField);

// writeFns: (type-name, write-fn-name) pairs for builtin write/writeln dispatch.
// readFns:  (type-name, read-fn-name)  pairs for builtin read/readln dispatch.
void impl_lower_call_stmt(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& calleeField,
                          const std::string& argumentsField,
                          const std::vector<std::pair<std::string, std::string>>& writeFns,
                          const std::string& newlineFn,
                          const std::vector<std::pair<std::string, std::string>>& readFns = {});

void impl_alloca_decl_idents(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& identifiersField);

void impl_lower_if(LoweringContext& C,
                   const ::bucle::ast::BaseASTNode& node,
                   const std::string& conditionField,
                   const std::string& thenField,
                   const std::string& elseField);

void impl_lower_while(LoweringContext& C,
                      const ::bucle::ast::BaseASTNode& node,
                      const std::string& conditionField,
                      const std::string& bodyField);

void impl_lower_repeat(LoweringContext& C,
                       const ::bucle::ast::BaseASTNode& node,
                       const std::string& bodyField,
                       const std::string& conditionField);

void impl_lower_for(LoweringContext& C,
                    const ::bucle::ast::BaseASTNode& node,
                    const std::string& varField,
                    const std::string& initField,
                    const std::string& conditionField,
                    const std::string& bodyField,
                    const std::string& stepValueField);

void impl_lower_loop_ctrl(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& typeField);

void impl_lower_case(LoweringContext& C,
                     const ::bucle::ast::BaseASTNode& node,
                     const std::string& valueField,
                     const std::string& caseItemsField,
                     const std::string& selectorsField,
                     const std::string& statementField,
                     const std::string& otherwiseField);

// ptrVarField: AST field of the pointer variable identifier.
// Allocates sizeof(pointee) bytes on the heap and stores the result into the pointer slot.
void impl_lower_new_stmt(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& ptrVarField);

// Loads the pointer value and calls free on it.
void impl_lower_dispose_stmt(LoweringContext& C,
                              const ::bucle::ast::BaseASTNode& node,
                              const std::string& ptrVarField);

void impl_emit_goto(LoweringContext& C,
                    const ::bucle::ast::BaseASTNode& node,
                    const std::string& labelField);

void impl_lower_label_entry(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& labelField,
                            const std::string& statementField);

void impl_lower_program(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& declarationsField,
                        const std::string& mainField);

// implField:  field holding ImplementationSectionASTNode (IMPLEMENTATION).
// initField:  field holding CompoundStatementASTNode for initialization, or empty.
// finalField: field holding CompoundStatementASTNode for finalization, or empty.
void impl_lower_unit(LoweringContext& C,
                     const ::bucle::ast::BaseASTNode& node,
                     const std::string& nameField,
                     const std::string& implField,
                     const std::string& initField,
                     const std::string& finalField);

// routineKind: "Procedure" or "Function".
// returnTypeField: field name for the return type node; empty for procedures.
void impl_lower_routine_decl(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& routineKind,
                             const std::string& identField,
                             const std::string& parametersField,
                             const std::string& implField,
                             const std::string& returnTypeField);

// ---- FOR / NEXT opcodes ----
// Rely on C.forLoops populated by lower_sm_program's pre-scan.

// FOR statement: init var, store limit and step, vacuity check (skip to postLine
// if the loop body would never execute), then fall through to body.
void impl_lower_sm_for(LoweringContext& C,
                       const ::bucle::ast::BaseASTNode& node,
                       const std::string& varField,
                       const std::string& fromField,
                       const std::string& toField,
                       const std::string& stepField);

// NEXT statement: step the variable, compare with limit, loop back to bodyLine or
// fall through to the line after NEXT.
void impl_lower_sm_next(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& varField);

// ---- GOTO-style state-machine opcodes ----
// These ops use C.pcSlot / C.gosubStk / C.gosubSp / C.smDispatch set up by
// lower_sm_program. They are no-ops if those fields are not initialised.

// Builds the state-machine dispatch loop for a BASIC program block.
// Collects line numbers from linesField, creates the dispatch + check + line blocks,
// lowers each line's statements via lowerStmtCallback, and adds fall-through edges.
// Sets C.pcSlot, C.gosubStk, C.gosubSp, C.smDispatch on the context.
void impl_lower_sm_program(LoweringContext& C,
                           const ::bucle::ast::BaseASTNode& node,
                           const std::string& linesField);

// GOTO: stores target line number to pcSlot and branches to smDispatch.
void impl_lower_sm_goto(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& targetField);

// GOSUB: pushes smNextLine onto the gosub stack, stores target to pcSlot,
// branches to smDispatch.
void impl_lower_sm_gosub(LoweringContext& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& targetField);

// RETURN: pops the gosub stack into pcSlot, branches to smDispatch.
void impl_lower_sm_return(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node);

// BASIC IF/THEN: evaluates CONDITION as f64, branches on != 0.0.
// THEN_BRANCH is a statement sequence; falls through to a merge block.
// No ELSE branch (BUBAS line-IF has no ELSE).
void impl_lower_basic_if(LoweringContext& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& conditionField,
                         const std::string& thenField);

// Emits a raw i8* string constant (no PascalString wrapping).
// Use for languages whose string type is a plain C char* (e.g. BUBAS).
void impl_emit_raw_cstr(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& fieldName);

// ---- f64-typed opcodes (no semantic analysis required) ----
// For languages such as BUBAS where all numeric values are doubles and variables
// are resolved by name rather than through a semantic symbol table.

// Emits a double constant from a scalar double field (no sem type lookup).
void impl_emit_f64_const(LoweringContext& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& valueField);

// f64 unary: '+' pass-through; '-' negates; 'not' emits 0.0/1.0 boolean NOT.
void impl_emit_f64_unary(LoweringContext& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& operField,
                         const std::string& operandField);

// f64 binary arithmetic (+,-,*,/,^) and relational/logical ops.
// Relational ops (=,<>,<,<=,>,>=) produce 0.0 (false) or 1.0 (true).
// 'and'/'or' treat non-zero as true and return 0.0 or 1.0.
// '^' calls an external bubas_pow(f64,f64)->f64.
void impl_emit_f64_binary(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& operField,
                          const std::string& lhsField,
                          const std::string& rhsField);

// Name-based f64 variable: creates an f64 alloca in C.namedSlots on first use.
// Loads the value into C.val (read) or stores the slot in C.addr (assignment target).
void impl_load_f64_var(LoweringContext& C,
                       const ::bucle::ast::BaseASTNode& node,
                       const std::string& identField,
                       const std::string& roleField,
                       const std::string& addrRole);

// Evaluates RHS then LHS (in address context); stores f64 from C.val to C.addr.
void impl_lower_f64_assign(LoweringContext& C,
                           const ::bucle::ast::BaseASTNode& node,
                           const std::string& lhsField,
                           const std::string& rhsField);

// Emits ret i32 0 — BASIC STOP statement.
void impl_lower_basic_stop(LoweringContext& C,
                           const ::bucle::ast::BaseASTNode& node);

// BASIC PRINT statement: iterates the SEQUENCE child.
// For each PrintExpressionItemASTNode calls printNumFn or printStrFn (detected by
// presence of a "text" scalar field on the expression node).
// PrintSeparatorItemASTNode "comma" calls printTabFn; "semicolon" is silent.
// A trailing newline (printNlFn) is emitted unless the last item was a separator.
void impl_lower_basic_print(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& sequenceField,
                            const std::string& printNumFn,
                            const std::string& printStrFn,
                            const std::string& printNlFn,
                            const std::string& printTabFn);

// BASIC program block: creates main() with an entry block, iterates the
// linesField sequence as statements, then emits ret i32 0 if unterminated.
void impl_lower_basic_program(LoweringContext& C,
                              const ::bucle::ast::BaseASTNode& node,
                              const std::string& linesField);

// BUBAS DIM statement: allocates a flat f64 array; records base pointer and
// compile-time dimension sizes in C.arraySlots / C.arrayDims.
void impl_lower_bubas_dim(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& identField,
                          const std::string& dimsField);

// BUBAS array element access (read or write).
// Computes the 0-based flat index from C.arrayDims and the evaluated INDEX chain,
// emits a GEP, then loads (value) or stores the element address (assignment target).
void impl_lower_bubas_array_access(LoweringContext& C,
                                   const ::bucle::ast::BaseASTNode& node,
                                   const std::string& varField,
                                   const std::string& indexField,
                                   const std::string& roleField);

// BUBAS string literal: calls bubas_string_from_cstr; sets C.isStr[node].
void impl_lower_bubas_string_literal(LoweringContext& C,
                                     const ::bucle::ast::BaseASTNode& node,
                                     const std::string& valueField);

// BUBAS identifier load: $-suffix detection; dispatches strSlots vs namedSlots;
// sets C.isStr[node].  Initialises new string/numeric slots on first use.
void impl_lower_bubas_identifier(LoweringContext& C,
                                 const ::bucle::ast::BaseASTNode& node,
                                 const std::string& identField,
                                 const std::string& roleField);

// BUBAS assignment: string path uses arc_release(old)+store(new); numeric uses
// store_f64 via namedSlots.
void impl_lower_bubas_assign(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& targetField,
                             const std::string& valueField);

// BUBAS binary operator: string + → concat; string comparisons via bubas_string_cmp;
// numeric operators fall through to the f64 path.
void impl_lower_bubas_binary_op(LoweringContext& C,
                                const ::bucle::ast::BaseASTNode& node,
                                const std::string& opField,
                                const std::string& lhsField,
                                const std::string& rhsField);

// BUBAS string unary function: CHR$/STR$ dispatch on name.
void impl_lower_bubas_string_unary_fn(LoweringContext& C,
                                      const ::bucle::ast::BaseASTNode& node,
                                      const std::string& nameField,
                                      const std::string& argField);

// BUBAS string-arg numeric function: CODE/VAL dispatch on name.
void impl_lower_bubas_string_arg_numeric_fn(LoweringContext& C,
                                            const ::bucle::ast::BaseASTNode& node,
                                            const std::string& nameField,
                                            const std::string& argField);

// BUBAS DEF FN declaration: creates a BIR function with f64 params; body is the
// return value.  Return type is f64 (numeric FN) or i8* (string FN, $ suffix).
// nameField: NAME child (IdentifierASTNode with TYPE child).
// paramsField: PARAMETERS child (SequenceItemASTNode chain of IdentifierASTNode).
// bodyField: BODY child (expression).
void impl_lower_bubas_def_fn(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& nameField,
                             const std::string& paramsField,
                             const std::string& bodyField);

// BUBAS FN call: direct call to a user-defined function.
// calleeField: CALLEE child (IdentifierASTNode; name + TYPE give function name/return type).
// argumentsField: ARGUMENTS child (SequenceItemASTNode chain; items pre-evaluated post-order).
void impl_lower_bubas_fn_call(LoweringContext& C,
                              const ::bucle::ast::BaseASTNode& node,
                              const std::string& calleeField,
                              const std::string& argumentsField);

// ---- BIR-8: INPUT, numeric unary math functions, RND ----

// BUBAS INPUT statement: reads a numeric or string variable from stdin.
// Numeric: emits call to bubas_input_number(&slot).
// String: ARC-releases old value, emits call to bubas_read_string(), stores result.
void impl_lower_bubas_input(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& targetField);

// BUBAS numeric unary math function (SIN, COS, EXP, LN, SQR, ABS, INT, ATN, ASN, ACS, TAN, SGN).
// Maps BASIC name → libm external function or bubas_sgn for SGN.
void impl_lower_bubas_numeric_unary_fn(LoweringContext& C,
                                       const ::bucle::ast::BaseASTNode& node,
                                       const std::string& nameField,
                                       const std::string& argField);

// BUBAS RND: emits call to bubas_rnd() → f64 in [0, 1).
void impl_lower_bubas_rnd(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node);

} // namespace bucle::lower::ops

#endif // BUCLE_LOWERING_OPS_LOWER_OPS_HPP
