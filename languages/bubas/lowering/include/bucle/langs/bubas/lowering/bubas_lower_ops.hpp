// =============================================
// File: languages\bubas\lowering\include\bucle\langs\bubas\lowering\bubas_lower_ops.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_LOWERING_BUBAS_LOWER_OPS_HPP
#define BUCLE_LANGS_BUBAS_LOWERING_BUBAS_LOWER_OPS_HPP

#include <bucle/langs/bubas/lowering/context.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

#include <string>

namespace bucle::langs::bubas::lowering::ops {

// All BUBAS Tier C lowering op implementations.
// These functions are called by both the dynamic dispatcher (registered via
// registerLangOpcodeDispatcher) and the generated hardcoded lowering engine
// (GeneratedLowerer in lowering_engine.cpp).  Both paths construct a
// bubas::lowering::Context; the dispatcher performs a safe downcast from
// LoweringContext& before calling into this namespace.

// ---- FOR / NEXT state-machine opcodes ----

void impl_lower_sm_for(Context& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& varField,
                        const std::string& fromField,
                        const std::string& toField,
                        const std::string& stepField);

void impl_lower_sm_next(Context& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& varField);

// ---- GOTO-style state-machine opcodes ----

void impl_lower_sm_program(Context& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& linesField);

void impl_lower_sm_goto(Context& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& targetField);

void impl_lower_sm_gosub(Context& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& targetField);

void impl_lower_sm_return(Context& C,
                           const ::bucle::ast::BaseASTNode& node);

// ---- BASIC control flow ----

void impl_lower_basic_if(Context& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& conditionField,
                          const std::string& thenField);

// ---- Raw string / f64 expression opcodes ----

void impl_emit_raw_cstr(Context& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& fieldName);

void impl_emit_f64_const(Context& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& valueField);

void impl_emit_f64_unary(Context& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& operField,
                          const std::string& operandField);

void impl_emit_f64_binary(Context& C,
                           const ::bucle::ast::BaseASTNode& node,
                           const std::string& operField,
                           const std::string& lhsField,
                           const std::string& rhsField);

void impl_load_f64_var(Context& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& identField,
                        const std::string& roleField,
                        const std::string& addrRole);

void impl_lower_f64_assign(Context& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& lhsField,
                            const std::string& rhsField);

// ---- BASIC statement opcodes ----

void impl_lower_basic_stop(Context& C,
                            const ::bucle::ast::BaseASTNode& node);

void impl_lower_basic_print(Context& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& sequenceField,
                             const std::string& printNumFn,
                             const std::string& printStrFn,
                             const std::string& printNlFn,
                             const std::string& printTabFn);

void impl_lower_basic_program(Context& C,
                               const ::bucle::ast::BaseASTNode& node,
                               const std::string& linesField);

// ---- BUBAS array opcodes ----

void impl_lower_bubas_dim(Context& C,
                           const ::bucle::ast::BaseASTNode& node,
                           const std::string& identField,
                           const std::string& dimsField);

void impl_lower_bubas_array_access(Context& C,
                                    const ::bucle::ast::BaseASTNode& node,
                                    const std::string& varField,
                                    const std::string& indexField,
                                    const std::string& roleField);

// ---- BUBAS string opcodes ----

void impl_lower_bubas_string_literal(Context& C,
                                      const ::bucle::ast::BaseASTNode& node,
                                      const std::string& valueField);

void impl_lower_bubas_identifier(Context& C,
                                  const ::bucle::ast::BaseASTNode& node,
                                  const std::string& identField,
                                  const std::string& roleField);

void impl_lower_bubas_assign(Context& C,
                              const ::bucle::ast::BaseASTNode& node,
                              const std::string& targetField,
                              const std::string& valueField);

void impl_lower_bubas_binary_op(Context& C,
                                 const ::bucle::ast::BaseASTNode& node,
                                 const std::string& opField,
                                 const std::string& lhsField,
                                 const std::string& rhsField);

void impl_lower_bubas_string_unary_fn(Context& C,
                                       const ::bucle::ast::BaseASTNode& node,
                                       const std::string& nameField,
                                       const std::string& argField);

void impl_lower_bubas_string_arg_numeric_fn(Context& C,
                                             const ::bucle::ast::BaseASTNode& node,
                                             const std::string& nameField,
                                             const std::string& argField);

// ---- BUBAS user-defined functions ----

void impl_lower_bubas_def_fn(Context& C,
                              const ::bucle::ast::BaseASTNode& node,
                              const std::string& nameField,
                              const std::string& paramsField,
                              const std::string& bodyField);

void impl_lower_bubas_fn_call(Context& C,
                               const ::bucle::ast::BaseASTNode& node,
                               const std::string& calleeField,
                               const std::string& argumentsField);

// ---- BIR-8: INPUT, numeric unary math functions, RND ----

void impl_lower_bubas_input(Context& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& targetField);

void impl_lower_bubas_numeric_unary_fn(Context& C,
                                        const ::bucle::ast::BaseASTNode& node,
                                        const std::string& nameField,
                                        const std::string& argField);

void impl_lower_bubas_rnd(Context& C,
                           const ::bucle::ast::BaseASTNode& node);

void impl_lower_bubas_timer(Context& C,
                            const ::bucle::ast::BaseASTNode& node);

void impl_lower_bubas_ticks(Context& C,
                            const ::bucle::ast::BaseASTNode& node);

void impl_lower_bubas_msec(Context& C,
                           const ::bucle::ast::BaseASTNode& node);

// BUCLE/CMDLN-ARGS-1: COMMANDCOUNT, the number of user arguments.
void impl_lower_bubas_command_count(Context& C,
                                    const ::bucle::ast::BaseASTNode& node);

// BUCHAR/1-43: SHELL(path$, arg$, ...), which starts another program with this
// one's console and answers its exit code as a BUBAS number.
void impl_lower_bubas_shell(Context& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& argumentsField);

} // namespace bucle::langs::bubas::lowering::ops

#endif // BUCLE_LANGS_BUBAS_LOWERING_BUBAS_LOWER_OPS_HPP
