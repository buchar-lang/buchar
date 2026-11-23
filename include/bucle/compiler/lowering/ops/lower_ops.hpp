// =============================================
// File: include/bucle/compiler/lowering/ops/lower_ops.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LOWERING_OPS_LOWER_OPS_HPP
#define BUCLE_LOWERING_OPS_LOWER_OPS_HPP

#include <bucle/compiler/lowering/context.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/sem/builtin.hpp>

#include <functional>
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

// ---- Source names in the native symbol table (BUCHAR/1-42) ----
//
// A program module owns exactly one runtime (P5), so it carries every runtime
// symbol its fragments and IRBuilder bodies reference alongside whatever the
// user declared. A bare identifier taken from source and used as a link name
// therefore shares one namespace with the C runtime, and a collision there is
// silent at both layers it can occur:
//
//   * in BIR, a find-or-create by name merges a user routine with a bodiless
//     runtime stub of the same spelling, so `def write_newline()` becomes the
//     definition core's newline writer calls;
//   * in LLVM, a global variable and a runtime declaration of one name become
//     one symbol, and because a call through a `ptr` is well-formed under
//     opaque pointers neither the BIR nor the LLVM verifier objects. `var pow`
//     beside `^` emits `call double @pow(...)` against `@pow = global i64 0`
//     and the program calls its own data.
//
// Both are closed by never letting a bare source name be a link name. The
// spelling below carries a `.`, which no C identifier may contain, so it cannot
// collide with a runtime symbol; the length prefix keeps it injective, so two
// distinct source names stay distinct and no user identifier can reproduce one.
// It is the same argument BUCHAR's `module_owned_link_name` already rests on,
// applied to the names that never reached it.
//
// Language-neutral by construction (LA1): it encodes no language's naming
// policy, only the requirement that a source name not be spelled as a runtime
// one. A lowering that has already made a name injective — a BUCHAR module
// export, say — must not pass it through here a second time.
std::string impl_source_link_name(const std::string& sourceName);

// ---- A global-backed symbol's slot (BUCLE/LOWER-2) ----
//
// `C.slots` and `C.symToGlobal` answer the same question for different storage:
// where does this symbol live. A symbol registered in `symToGlobal` — a
// module-level declaration, a cross-module import — lives at a named global's
// address, and every read, write and GEP reaches it through the same `slots`
// abstraction a local alloca uses. Establishing that entry is the one step
// connecting the two maps, and this is the only statement of it.
//
// It exists as an entry point because `ensure_slot`, its first caller, is
// reached only from an identifier lowering. A language needing a base pointer
// for a spelling that lowers no identifier — a qualified module export under a
// subscript, a top-level global primed at its declaration — has to establish
// the entry itself, and before this restated the computation rather than
// calling it (BUCHAR/1-44). The pointer type a global's address takes is core's
// answer to give, so a language asking for it must not have to know it.
//
// Returns true when `sym` is global-backed and a slot now exists for it; false
// when it is not, which leaves `C.slots` untouched and is how `ensure_slot`
// tells the global case from the alloca case. A symbol that already has a slot
// returns true without emitting anything: the address is a constant valid for
// the whole frame, so materializing it twice would be redundant, not wrong.
//
// Within a frame — `C.currentFn` with at least one block — the address always
// goes into the entry block at `C.allocaInsertIdx`, never at the insertion
// point: the cached slot is reused by every later use in the frame, so it must
// dominate all of them, wherever the first use happened to sit (BUCHAR/1-101).
// `hoistToEntry` is for a caller priming a slot at a declaration site: it
// declines — returning false — when there is no frame, where the default
// emits at the insertion point instead.
//
// Language-neutral by construction (LA1): it names no language and reads
// nothing but the generic context.
bool impl_materialize_global_slot(LoweringContext& C,
                                  const ::bucle::sem::Symbol* sym,
                                  bool hoistToEntry = false);

// ---- Narrow integer storage (BUCHAR/1-13) ----
//
// A narrow integer (`Type::intWidth` below 64) obeys one invariant: it exists
// only in memory. Its storage occupies exactly `intWidth` bits, every value read
// out of it is widened to 64, and every value written into it is truncated from
// 64. SSA values, arithmetic, call arguments and function signatures therefore
// stay uniformly 64-bit, which is what D4=C already promised and what keeps a
// narrow field or parameter from reaching a call boundary at its storage width.
//
// The split between the two type queries is the whole mechanism: `bir_type` is
// the *value* type and stays 64-bit, while `impl_bir_storage_type` is the type
// that occupies bytes. Layout sites — alloca, global, record field, array
// element — must ask for the storage type; everything else must not.

// The single definition of the narrow-storage rule: returns the narrow BIR
// integer type when `semTy` is an integer stored in fewer than 64 bits, and
// nullptr otherwise. Every caller keeps its own mapping for the nullptr case —
// core must not guess how a language represents its own kinds (LA1), and
// BUCHAR's `sem_to_bir` and core's `bir_type` genuinely disagree about
// dynarray, view and the set kinds.
::bucle::bir::Type* impl_narrow_int_bir_type(LoweringContext& C,
                                             const ::bucle::sem::Type* semTy);

// True when `semTy` is an integer whose storage is narrower than 64 bits, and
// its two conversions therefore have to be emitted.
bool impl_is_narrow_int(const ::bucle::sem::Type* semTy);

// BUCLE/VARIANT-1: the layout of a TaggedUnion - an i64 tag, then its payload
// width (taggedUnionPayloadBytes) rounded up to whole i64 words - and its
// struct name, which carries the width. The single definition: core's
// `bir_type` and a language's own sem-to-BIR mapping both answer a union with
// this, so the two cannot lay one union out twice.
::bucle::bir::Type* impl_tagged_union_bir_type(LoweringContext& C,
                                               const ::bucle::sem::Type* semTy);

// The IN-MEMORY width in bytes of a scalar semantic type, or 0 for a type that
// is not a scalar. The same number `size_of_ty(bir_type(semTy))` answers, asked
// in C++ because a caller needs it as a constant rather than as an emitted
// value — which is the right answer for emitting code and the wrong one for
// deciding what code to emit.
//
// A width is not language policy (LA1), so this is core's and there is one of
// it. Two callers depend on it agreeing with the stride the layout sites emit:
// the `.bud` decision between a raw byte move and a converting one, and
// BUCHAR's sparse element descriptor (BUCHAR/1-31). Neither may grow a width
// model of its own.
//
// HAND-SYNC OBLIGATION, core to core: this must track `bir_type` and
// `impl_narrow_int_bir_type`. The asymmetry that makes it necessary is that a
// narrow integer is stored at its declared width while `char` is NOT in the
// integer family, so it takes bir_type's i64 arm and occupies eight bytes.
long long impl_scalar_storage_bytes(const ::bucle::sem::Type* semTy);

// BUCLE/RUNTIME-7 (7-J), DG-RT-J: guard an integer division whose divisor is
// runtime state. Emits a compare against zero and a branch to a terminating
// report, leaving the caller to emit the ordinary sdiv/srem afterwards; the
// whole guard folds away wherever the optimizer can see the divisor is
// non-zero, which is every constant divisor the semantic check let through.
//
// `op` is the operator the program wrote - `/`, `div`, `//`, `mod`, `%` - or
// the builtin's own name, and reaches the message as a literal. Core emits it
// for the shared binary operators; a language calls it wherever it lowers an
// integer division of its own, which is what keeps one contract behind five
// spellings in three languages.
//
// BUCLE/RUNTIME-7 (7-J), DG-RT-J: true when semantics folded `node` to a
// non-zero integer constant, and the caller therefore needs no runtime guard -
// semantics has already rejected every constant divisor that WAS zero. Reads
// the node's own folded value, or an immutable binding's through its
// declaration, which is the same proof the semantic half uses, so the two
// cover complementary sets.
bool impl_divisor_is_proven_nonzero(LoweringContext& C,
                                    const ::bucle::ast::BaseASTNode* node);

// The caller establishes that `divisor` is an INTEGER value: this emits an
// `icmp eq i64` and would fail IR verification over anything else. Core reads
// the divisor's own semantic type, a kernel call site reads the element width
// it already dispatched on, and neither can read it off the BIR value, whose
// arithmetic ops carry no domain. A no-op outside a function body, or when
// `divisor` is kNoValue.
void impl_emit_nonzero_divisor_guard(LoweringContext& C,
                                     const char* op,
                                     ::bucle::bir::ValueId divisor);

// BUCLE/RUNTIME-8 (DG-RT-L): trap when `ptr` is null, reporting `site` as the
// operation that ran out of memory. For an allocation whose caller has no
// status channel; a kernel that has one keeps returning ALLOCATION_FAILED
// through its workspace instead. `ptrBirTy` is `ptr`'s own BIR pointer type,
// used to spell the null it is compared against. A no-op outside a function
// body, or when `ptr` is kNoValue.
void impl_emit_nonnull_guard(LoweringContext& C,
                             const char* site,
                             ::bucle::bir::Type* ptrBirTy,
                             ::bucle::bir::ValueId ptr);

// Read a scalar out of `address`: loads at the storage width and sign- or
// zero-extends to 64 bits when `semTy` is narrow, and is a plain load of
// `valueBirTy` otherwise. `valueBirTy` is the caller's own value type, so the
// non-narrow path is exactly the load the caller would have emitted itself.
// Returns kNoValue only when `address` is kNoValue.
::bucle::bir::ValueId impl_load_scalar(LoweringContext& C,
                                       const ::bucle::sem::Type* semTy,
                                       ::bucle::bir::Type* valueBirTy,
                                       ::bucle::bir::ValueId address);

// Materialise the implicit widening of a scalar value into the complex domain:
// a value of `srcTy` becoming a value of `dstTy` where `dstTy` is Complex and
// `srcTy` is not. Returns `value` untouched whenever that is not the situation,
// so a call site can apply it unconditionally.
//
// BUCHAR/1-3B. This exists because the widening is otherwise invisible: the
// BIR-to-LLVM store coercion repairs scalar-to-scalar mismatches (int to real
// and back, narrow-int truncation), but a real value reaching a { f64, f64 }
// slot matches none of its cases and is stored raw — writing eight bytes of a
// sixteen-byte slot and leaving the imaginary component as whatever the storage
// held. That is silent: it is a valid `store` under opaque pointers, so no
// verifier objects, and it reads as correct wherever the storage happened to be
// zeroed. Every producer of a complex-typed value must therefore widen here
// rather than rely on the backstop.
//
// The layout comes from `bir_type`, so this cannot drift from the mapping the
// storage paths use, and the domain question is asked of the 1-3A lattice so
// the narrow integer spellings widen too.
//
// BUCHAR/1-52: the same reasoning reaches a Real `dstTy` when `srcTy` is an
// unsigned 64-bit integer (impl_is_unsigned_wide). The store coercion that
// repairs int-to-real converts SIGNED, so such a value is converted here with
// uitofp instead; every other Real destination is still left to the coercion.
::bucle::bir::ValueId impl_widen_to_complex(LoweringContext& C,
                                            const ::bucle::sem::Type* dstTy,
                                            const ::bucle::sem::Type* srcTy,
                                            ::bucle::bir::ValueId value);

// BUCHAR/5-38: a machine integer stored into an arbitrary-precision slot,
// converted through the runtime entry points the language named in its
// lowering contract (LoweringContext::bigIntFromI64Fn / bigIntFromU64Fn). The
// result is a fresh +1 registered as a statement temporary, so a consumer that
// owns its slot moves it with consumeArcTemp and one that only borrows it, as
// a call argument does, leaves it to the statement drain. Any other pair of
// types, or a language that named no entry points, returns `value` unchanged.
// A caller that copies ARC values in widens FIRST, so the copy-in sees the
// registered temporary and moves it.
::bucle::bir::ValueId impl_widen_to_bigint(LoweringContext& C,
                                           const ::bucle::sem::Type* dstTy,
                                           const ::bucle::sem::Type* srcTy,
                                           ::bucle::bir::ValueId value);

// BUCHAR/1-96 (DG-1-96-C): a `char` stored into a `string` slot becomes the
// one-character string, built as `str(c)` builds it. The result is a fresh +1
// registered as a statement temporary, handed on exactly as the bigint
// widening above hands on its own. Any other pair of types returns `value`
// unchanged; semantics admits the pair only where the language widens it.
::bucle::bir::ValueId impl_widen_char_to_string(LoweringContext& C,
                                                const ::bucle::sem::Type* dstTy,
                                                const ::bucle::sem::Type* srcTy,
                                                ::bucle::bir::ValueId value);

// BUCHAR/1-52 (DG-1-52-B): true when `semTy` is an integer the language reads
// as unsigned across all 64 bits - the language set `unsignedIntegers`, the
// kind is one `isUnsignedIntKind` names, and its storage is not narrow. Such a
// value is the one whose top bit is magnitude rather than sign, so it is the
// one every signed instruction misreads.
bool impl_is_unsigned_wide(const LoweringContext& C,
                           const ::bucle::sem::Type* semTy);

// BUCHAR/1-52: an integer value of `semTy` as an f64 - uitofp when
// impl_is_unsigned_wide, sitofp otherwise.
::bucle::bir::ValueId impl_int_to_f64(LoweringContext& C,
                                      const ::bucle::sem::Type* semTy,
                                      ::bucle::bir::ValueId value);

// Write a 64-bit scalar into `address`, truncating to the storage width first
// when `semTy` is narrow, and storing `valueBirTy` unchanged otherwise.
void impl_store_scalar(LoweringContext& C,
                       const ::bucle::sem::Type* semTy,
                       ::bucle::bir::Type* valueBirTy,
                       ::bucle::bir::ValueId address,
                       ::bucle::bir::ValueId value);

// ---- Expression opcodes ----

// fieldName non-empty: reads node.getFieldStr(fieldName) to obtain the string.
// fieldName empty: uses literalValue directly.
// stringFromLiteralFn: if non-empty, wraps the C string via this runtime function;
//   if empty, emits a raw const_cstr pointer (for languages without heap string allocation).
// arcOwned (Tier B): the literal helper returns an ARC-owning +1 that no symbol
//   names, so register it as a temporary of the enclosing frame. Default false
//   keeps a language that does not declare it byte-identical.
void impl_emit_const_cstr(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& fieldName,
                          const std::string& literalValue,
                          const std::string& stringFromLiteralFn,
                          bool arcOwned = false);

// fieldName non-empty: reads node.getFieldStr(fieldName), treats "true"/"1" as true.
// fieldName empty: uses literalValue directly.
void impl_emit_const_i1(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& fieldName,
                        bool literalValue);

void impl_emit_const_char(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& fieldName,
                          const std::string& escapePolicy);

void impl_emit_number_const(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& valueField);

// inputFns: (BuiltinKind, runtime-function-name) pairs for builtin value identifiers.
// arcOwnedResults carries the same Tier-B ownership claim as impl_emit_call, for
// the zero-argument call a function name or function variable makes in value
// position: an unbound ARC-owning result is registered as a statement temporary.
void impl_load_symbol_value(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& roleField,
                            const std::string& addrRole,
                            const std::vector<std::pair<::bucle::sem::BuiltinKind,
                                                        std::string>>& inputFns,
                            const std::string& stringFromLiteralFn = "",
                            bool arcOwnedResults = false);

void impl_emit_unary_op(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& operField,
                        const std::string& operandField);

// stringConcatFn: runtime function for string concatenation via `+` (e.g. "buchar_string_concat").
//   If empty, string `+` falls through to integer add (unhandled).
// stringEqFn: runtime function for string content-equality (e.g. "pascal_string_eq").
//   If empty, string equality operators are skipped (treated as unhandled).
//   Handles both Pascal-style `=`/`<>` and BUCHAR-style `==`/`!=`.
void impl_emit_binary_op(LoweringContext& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& operField,
                         const std::string& lhsField,
                         const std::string& rhsField,
                         const std::string& stringConcatFn,
                         const std::string& stringEqFn,
                         const std::string& intToStrFn = {},
                         const std::string& floatToStrFn = {},
                         bool preferStringViews = true,
                         // arcOwnedStrings (Tier B): string results of this op are
                         // ARC-owning +1 temporaries; register them with the frame.
                         // Default false keeps a language that omits it identical.
                         bool arcOwnedStrings = false);

// BUCHAR/1-96 (DG-1-96-A): the right operand of `node` that an expression walk
// must leave to the binary op, or null. Non-null only when the language set
// `shortCircuitLogical`, `node` is that binary node with an `and`, `or` or
// `nand` whose result is `bool`, and a function is being lowered. The operand is
// recorded in `C.deferredLogicalOperands`, where impl_emit_binary_op finds it.
// Both engines' walks call this, so both leave out the same operands (P6).
const ::bucle::ast::BaseASTNode*
defer_logical_operand(LoweringContext& C, const ::bucle::ast::BaseASTNode& node);

// builtinFns: (name, runtime-function-name) pairs for standard builtin dispatch.
//   Keys: "Abs", "AbsReal", "Trunc", "Round", "Sqrt", "Ord", "Length", "Concat",
//         "Copy", "Pos", "Insert", "Delete",
//         "Print" (int), "PrintF64", "PrintBool", "PrintString".
//   Missing keys cause the corresponding builtin to be silently skipped.
// pureFns: runtime-function names (the values of builtinFns, not its keys) that
//   the language declares side-effect-free. A declaration named here is marked
//   bir::Function::isPure, which the backend realizes as LLVM attributes so the
//   middle end may merge repeated calls with equal arguments. Core never decides
//   that a name is pure; it only transports the language's claim (Tier B).
// addressInlineAggregateArgs selects an address-passed record/tuple parameter
// ABI; false preserves the ordinary by-value ABI for languages that omit it.
void impl_emit_call(LoweringContext& C,
                    const ::bucle::ast::BaseASTNode& node,
                    const std::string& calleeField,
                    const std::string& argumentsField,
                    const std::vector<std::pair<std::string, std::string>>& builtinFns,
                    const std::vector<std::string>& pureFns = {},
                    bool preferStringViews = true,
                    bool addressInlineAggregateArgs = false,
                    // arcOwnedResults (Tier B): a call of this language whose
                    // result type is ARC-owning returns a +1 the caller owns, and
                    // the ARC-string builtins reached from here (str/concat/copy/
                    // input) return a fresh string. Register such an unbound
                    // result as a statement temporary. Default false keeps a
                    // language that omits it identical.
                    bool arcOwnedResults = false);

// Emit a user routine call when language-owned semantic resolution has already
// selected the symbol (for example, a qualified module member). Builtin
// dispatch remains the responsibility of impl_emit_call.
// arcOwnedResults carries the same Tier-B ownership claim as impl_emit_call:
// a resolved call whose result type is ARC-owning returns a +1 the caller owns,
// so an unbound result is registered as a statement temporary.
void impl_emit_resolved_call(
    LoweringContext& C,
    const ::bucle::ast::BaseASTNode& node,
    const ::bucle::sem::Symbol* symbol,
    const std::string& argumentsField,
    bool addressInlineAggregateArgs = false,
    bool arcOwnedResults = false);

// stringIndexBase (Tier B): the position a language calls a string's first
// byte, for `s[i]` - 1 in Pascal. Arrays carry their own low bound.
void impl_lower_array_access(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& varField,
                             const std::string& indexField,
                             const std::string& roleField,
                             long long stringIndexBase = 0);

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
// setFillRangeFn: runtime function for range elements; if empty, ranges are skipped.
// Children are assumed already evaluated post-order; C.val is read, not lowerExprCallback.
void impl_lower_set_literal(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& elementsField,
                             const std::string& setFillRangeFn);

// ---- Statement opcodes ----

// Emit arc_release for every ARC-owning local slot (and every `own`/Copy
// parameter that owns ARC) in C.slots at the current insertion point — the
// scope-exit release walk. Shared by the core program/subroutine lowering and by
// language lowerers that own their function/return lowering (BUCHAR). Pass
// `skipReturned` = the symbol being returned by identity from a `return <ident>`
// so its slot is not freed (ownership moves to the caller); nullptr otherwise.
void emit_scope_releases(LoweringContext& C,
                         const ::bucle::sem::Symbol* skipReturned = nullptr);

// Block-granular variant (5-22): releases only the ARC-owning locals/own-params
// whose declaring sem scope is exactly `scope`. Used by block-exit epilogs; a
// scope owning no ARC slots emits nothing (byte-identical no-op, DG-5-Q). Not
// yet called during Phase A — the block-exit call sites land in Phases B-E.
void emit_scope_releases_for(LoweringContext& C,
                             const ::bucle::sem::Scope* scope,
                             const ::bucle::sem::Symbol* skipReturned = nullptr);

// BUCHAR/1-11 R1: release the ARC temporaries the innermost frame still owns
// (LoweringContext::arcTempFrames), then pop it. Both lowering engines pair it
// with pushArcTempFrame at each statement and at each expression root, so the
// boundary is described once and dynamic and hardcoded agree by construction
// (P6).
//
// An expression-root frame never spans a branch, so a temporary produced in an
// `if` condition, a `match` selector or a for-in `where` predicate is released in
// the block that produced it rather than in a merge block that need not execute
// as often. Emits nothing when no temporary was registered, which keeps a
// language that registers none byte-identical. If the frame's block was
// terminated (a `return`, a loop jump), the values are dropped unreleased rather
// than emitted after a terminator — that path owns its own release, and dropping
// preserves the pre-existing leak instead of producing invalid IR.
void emit_arc_temp_frame_release(LoweringContext& C);

// BUCHAR/1-22: release the innermost frame's temporaries and clear it in place,
// without popping either temp stack.
//
// For the one statement that emits its own terminator, `return <expr>`. Its
// expression's temporaries are registered and the block is then closed inside a
// single statement, so emit_arc_temp_frame_release above reaches them only after
// they can no longer be released. Draining here, before the terminator, is the
// whole of the difference; clearing rather than popping keeps the engine's own
// pop of the same frame balanced.
//
// `break` and `continue` do not need this: their temporaries belong to a
// preceding statement that drains normally.
//
// The value being handed to the caller is excluded by withdrawing it first with
// consumeArcTemp / consumeArcAggregateTemp, not by a parameter here — ownership
// transfer stays expressed through the one layer boundary every consumer uses.
void emit_arc_temp_frame_drain_in_place(LoweringContext& C);

// BUCHAR/1-61: release the temporaries EVERY frame on the stack still owns,
// innermost first, without clearing or popping any of them.
//
// For a path that leaves the function: a `return` nested in a compound statement
// leaves the frames of the statements enclosing it as well as its own, and their
// pops run only after its terminator. Call it after
// emit_arc_temp_frame_drain_in_place, which has already emptied the returning
// statement's own frame. Every frame keeps its values, because each still owns
// them on the paths that do not return.
//
// The stack must hold only the current function's frames, so a language that
// calls this isolates the stack at each function boundary.
void emit_arc_temp_frames_release_on_exit(LoweringContext& C);

// BUCHAR/DYNARRAYVALUEINIT (DG-5-K): runtime helper names for dynarray
// value-semantics (Tier B — the caller supplies every name; core hardcodes none).
// Field roles:
//   newShapedFn   (i64 rank, i64 elemSize, i8* extents) -> i8*
//                 declaration-driven alloc; `extents` is a caller-owned run of
//                 `rank` i64 values, and the backing buffer is allocated with it
//   flatAddrFn    (i8*, i64 flat) -> i8*            row-major element address
//   cloneFn       (i8* src) -> i8*                  independent deep copy
//   fixed*Fn                                        fixed-string element init/copy
// Any name left empty disables the corresponding step (the helper degrades to
// kNoValue), so a caller that supplies only cloneFn still gets correct clone/move.
struct DynArrayRuntimeFns {
  std::string newShapedFn;
  std::string flatAddrFn;
  std::string cloneFn;
  // BUCHAR/1-12 (DG-INIT-B): a runtime-extent target cannot have its literal
  // element count checked at compile time, so the count is verified against the
  // allocated length at run time and trapped on mismatch. Both names are
  // required for that guard; leaving either empty disables it (a
  // compile-time-extent target never needs it).
  std::string lenFn;           // (i8*) -> i64            allocated element count
  std::string lengthErrorFn;   // (i64 got, i64 want)     length-mismatch trap
  // BUCHAR/DYNARRAYVALUEINIT-B3b-(2): per-kind deep-clone helpers for a BORROWED
  // collection element in an array literal. `cloneFn` above clones the array
  // itself; these clone an ELEMENT whose own kind is a collection, which the
  // literal-population path needs to give `[x, y]` value semantics when `x` and
  // `y` are variables rather than freshly constructed rvalues. Each is optional:
  // an empty name leaves that element kind moved as before, which is the
  // pre-existing behaviour for a language that supplies none.
  std::string listCloneFn;     // (i8*) -> i8*            deep-clone a list element
  std::string setCloneFn;      // (i8*) -> i8*            deep-clone a set element
  std::string mapCloneFn;      // (i8*) -> i8*            deep-clone a hashmap element
  std::string sparseArrayCloneFn;   // (i8*) -> i8*       deep-clone a sparse-array element
  std::string sparseMatrixCloneFn;  // (i8*) -> i8*       deep-clone a sparse-matrix element
};

// Declaration-driven default-zero allocation of a dynarray (rank from semTy).
// Extents come from semTy->arrayDims by default; when `runtimeExtents` is non-null
// and holds exactly `rank` values, those runtime i64 ValueIds override per-axis
// extents (5-19: a `dynarray` extent may be a runtime integer expression, marked
// in arrayDims with a negative sentinel). Returns the ARC pointer (i8*), or
// kNoValue if semTy is not a DynArray or fns.newShapedFn is empty.
::bucle::bir::ValueId impl_dynarray_default_alloc(
    LoweringContext& C, const ::bucle::sem::Type* semTy,
    const DynArrayRuntimeFns& fns,
    const std::vector<::bucle::bir::ValueId>* runtimeExtents = nullptr);

// Populate an already-allocated, committed dynarray `arr` from an array literal,
// row-major, storing each element BY VALUE (via fns.flatAddrFn). POD/aggregate
// elements only (element-ARC deferred).
void impl_populate_dynarray_from_literal(
    LoweringContext& C, ::bucle::bir::ValueId arr,
    const ::bucle::sem::Type* semTy, const ::bucle::ast::BaseASTNode* litNode,
    const DynArrayRuntimeFns& fns);

// Produce an OWNED (refcount-1) dynarray value for an initializer / assignment
// RHS, applying value semantics:
//   • ArrayLiteral        → default-alloc + populate
//   • borrowed lvalue     → clone (independent copy)
//   • owned rvalue        → move (return preLowered)
//   • null / unsupported  → default-alloc (or kNoValue if fns lack the step)
// `preLowered` is the RHS's already-lowered value (kNoValue ⇒ the helper lowers
// `valNode` itself). Shared by the BUCHAR value-declaration ops and core
// impl_lower_assign so both lower dynarray copies identically.
::bucle::bir::ValueId impl_dynarray_value_from_init(
    LoweringContext& C, const ::bucle::sem::Type* semTy,
    const ::bucle::ast::BaseASTNode* valNode, ::bucle::bir::ValueId preLowered,
    const DynArrayRuntimeFns& fns,
    const std::vector<::bucle::bir::ValueId>* runtimeExtents = nullptr);

// ---- In-place string append (BUCLE/STR-APPEND-1, DG-STR-APPEND-1-A) ----
//
// `s = s + t`, and an augmented `s += t`, append to the ARC `string` `s` through
// bucle_string_arc_append, which grows a string nobody else holds in place and
// concatenates a shared one into a fresh string (DG-6-9-A). A loop of appends is
// then linear. Promoted from BUCHAR/6-9's Tier-C lowering, so every name that
// varies by language is a parameter here. The kernel is not: it is BUCLE's string
// vocabulary, which RUNTIME-4 took out of `lower.json`.
//
// A language opts in by naming the shapes the recogniser reads. Naming none is
// what a language that defines no `bucle_string_arc_reserve` adapter - BUBAS -
// must do. intToStrFn / floatToStrFn stringify a numeric operand as the binary
// `+` does (5-16); empty leaves a numeric operand to its concatenation. The node
// spellings name the language's identifier and binary-operator nodes; an empty
// binaryNode leaves `+` alone. callArgsField names the argument list of a call
// semantics bound to the `Concat` builtin; empty leaves `Concat` alone.
struct StringAppendSpec {
  std::string intToStrFn;
  std::string floatToStrFn;
  std::string identifierNode = "IdentifierASTNode";
  std::string binaryNode;
  std::string operField;
  std::string lhsField = "LHS";
  std::string rhsField = "RHS";
  std::string callArgsField;
};

// The operand `t` when an assignment is `s = s + t` (DG-6-9-B) or
// `s := Concat(s, t)` (DG-STR-APPEND-1-B): its target a named ARC `string`, or a
// `ref` to one, and the left operand of a top-level `+`, or the first of
// `Concat`'s two arguments, that same name. `s = s + a + s` nests the target a
// level deeper and keeps its concatenation, because appending `a` first would
// change what the later `s` reads. nullptr for any other shape, for an operand
// the append cannot view, and for a spec that names neither shape.
const ::bucle::ast::BaseASTNode* impl_self_append_operand(
    const LoweringContext& C,
    const ::bucle::ast::BaseASTNode* lhsNode,
    const ::bucle::sem::Symbol* lhsSym,
    const ::bucle::ast::BaseASTNode* rhsNode,
    const StringAppendSpec& spec);

// Append `valueNode` to the ARC `string` stored at `storeAddr`. The operand is
// evaluated before the target is loaded, so an operand that reassigns the target
// is answered by the target it left behind. The slot's reference passes through
// the kernel, which consumes the one it is handed and returns the one to store,
// so the store is bare. False, having emitted nothing, when the operand is not a
// string, a `char`, or a number spec names a cast for.
bool impl_lower_string_append(LoweringContext& C,
                              ::bucle::bir::ValueId storeAddr,
                              const ::bucle::ast::BaseASTNode* valueNode,
                              const StringAppendSpec& spec);

// setFillRangeFn: runtime function for set-range filling (e.g. "pascal_set_fill_range").
//   If empty, range elements in inline set-literal fallbacks are skipped.
// collectionCloneFns: (kind-token, clone-fn) pairs for value-semantics ARC
//   collections (e.g. {"dynarray","buchar_dynarray_clone"}). When the LHS type's
//   kind is present, assignment deep-copies (clone/move + release-old); empty ⇒
//   plain store (PASCALLI and non-collection assignments are unaffected).
// stringAppend: `s := s + t` and `s := Concat(s, t)` append in place for a
//   spec that names their shapes.
void impl_lower_assign(LoweringContext& C,
                       const ::bucle::ast::BaseASTNode& node,
                       const std::string& lhsField,
                       const std::string& rhsField,
                       const std::string& setFillRangeFn,
                       const std::vector<std::pair<std::string, std::string>>&
                           collectionCloneFns = {},
                       const StringAppendSpec& stringAppend = {});

// The assignment engine impl_lower_assign runs once it has resolved its LHS to
// an address and a declared type: every value-semantics arm, from the
// fixed-string initializer through the ARC ownership discipline to the scalar
// store. Separated so a language whose LHS is not a plain symbol slot can reach
// the same arms with an address and a type it computed itself, rather than
// emitting a bare store that takes no ownership (BUCHAR/5-33). The RHS must
// already be lowered: the value is read from C.val[rhsNode].
void impl_assign_value_at(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode* rhsNode,
                          ::bucle::bir::ValueId addrV,
                          const ::bucle::sem::Type* storeSemTy,
                          const std::string& setFillRangeFn,
                          const std::vector<std::pair<std::string, std::string>>&
                              collectionCloneFns = {});

bool impl_initialize_fixed_string(
    LoweringContext& C,
    ::bucle::bir::ValueId destination,
    const ::bucle::sem::Type* destinationType,
    const ::bucle::ast::BaseASTNode* sourceNode);

// BUCHAR/5-26: is `sourceNode` a BORROWED lvalue — storage some other binding
// keeps owning (a variable, a parameter, a field, an element) — as opposed to an
// OWNED rvalue (a constructor temp, a literal, a call result) whose value has no
// other owner? The distinction decides move versus copy-in for every aggregate
// value transfer: an owned rvalue is moved, and cloning it instead strands the
// original in a temp no release path visits.
//
// Structural and language-independent: it reads node kind and symbol kind only.
// One definition, because a language classifier that disagreed with the core
// assignment path would leak on one side and double-free on the other.
bool impl_source_is_borrowed_lvalue(
    LoweringContext& C,
    const ::bucle::ast::BaseASTNode* sourceNode);

// DG-FS6-A: bulk-copy a trivially-copyable inline aggregate (record, tuple, or
// static array) from the source expression's storage into `destination` using a
// single BIR MemCopy, rather than materialising the whole aggregate as a
// first-class SSA value (which, for an aggregate embedding a large fixed string,
// would be a multi-megabyte SSA value). Returns true (and emits the copy) when
// `storeSemTy` is such an aggregate, its BIR layout is trivially copyable, and a
// source address is available; otherwise returns false and emits nothing, so the
// caller falls back to its scalar store path. The source must already have been
// lowered (so its address is in `C.addr`, or it is a plain aggregate variable
// whose slot can be resolved).
//
// BUCHAR/5-26: `sourceIsBorrowed` selects the ARC discipline applied after the
// bulk copy. A borrowed source (an identifier, field, or element the other side
// keeps owning) is copied in — `string` leaves retained, collection leaves
// deep-cloned — so both sides own independently. An OWNED rvalue (a constructor
// temp) is moved instead: its leaves already belong to nobody else, and cloning
// them strands the originals in a bare alloca no release path visits. It defaults
// to the copy-in behaviour every caller had before the distinction existed; a
// language passes `false` only where it has classified the source as owned.
// BUCHAR/1-22 (DG-1-22-C): `destinationIsStagingBuffer` marks a destination that
// is a transient hand-off buffer whose CONSUMER takes ownership — the element temp
// handed to a container runtime that copies in through its own element witness.
// Such a destination is bulk-copied and nothing else: copying in here as well
// retained every ARC leaf twice, once by lowering into a buffer nothing destroys
// and once by the runtime, leaking one reference per leaf per append. The
// borrowed/owned question does not arise for it either — a borrowed source is
// still owned by its variable and an owned rvalue is still drained at the
// statement boundary, so the source's own balance is untouched.
bool impl_copy_aggregate(
    LoweringContext& C,
    const ::bucle::sem::Type* storeSemTy,
    ::bucle::bir::ValueId destination,
    const ::bucle::ast::BaseASTNode* sourceNode,
    bool sourceIsBorrowed = true,
    bool destinationIsStagingBuffer = false);

// ─── BUCLE/VARIANT-1 (DG-VARIANT-1-A): closed tagged-union box and checked unbox
//
// Core owns the mechanism: storing a value into alternative k (tag, payload,
// ARC ownership), copying a whole union, testing and projecting alternative k.
// Which k a value enters or a projection names is a SEMANTIC fact, read from
// `sem::Context::taggedUnionAlternative`, so core learns no acceptance rule, tag
// number or spelling. An ARC alternative is held by reference and must be one a
// retain copies (string, bigint, resource); a collection alternative would need
// a clone the union has no name for, and is refused as an internal error.

// How a store treats the destination and the source's ownership.
enum class TaggedUnionStore {
  // Fresh storage: take the source's reference - move an owned temporary,
  // retain a borrowed lvalue.
  Initialize,
  // Live storage: as Initialize, after destroying the old active payload, which
  // happens once the source has been lowered. A self-assignment is a no-op.
  Overwrite,
  // A transient argument buffer that must own its value independently: always
  // copy in. The caller registers it as a statement temporary, whose drain
  // releases it after the consumer has copied in its own reference.
  Staging,
};

// The storage a union-typed expression occupies: an exposed address, else a
// named union's slot, else the value of a union-typed producer (whose value is
// its address). kNoValue when it has none.
::bucle::bir::ValueId impl_tagged_union_address(
    LoweringContext& C,
    const ::bucle::ast::BaseASTNode* node);

// The alternative semantics recorded for `node` in `unionTy`, or -1 after
// recording an internal lowering error: a box or projection with no record is a
// semantic pass that accepted a value without saying where it goes.
long long impl_tagged_union_alternative(
    LoweringContext& C,
    const ::bucle::ast::BaseASTNode* node,
    const ::bucle::sem::Type* unionTy);

// Store `sourceNode`'s value into the union at `destination`: a union-typed
// source is copied whole, any other is boxed into its recorded alternative.
// Lowers the source first if nothing has. Returns false, emitting nothing, when
// the source has no value or storage to store.
bool impl_store_tagged_union(
    LoweringContext& C,
    ::bucle::bir::ValueId destination,
    const ::bucle::sem::Type* unionTy,
    const ::bucle::ast::BaseASTNode* sourceNode,
    TaggedUnionStore mode);

// Tier B: `value is T` - true when the union in `valueField` holds the
// alternative recorded for `node`.
void impl_lower_tagged_union_is(LoweringContext& C,
                                const ::bucle::ast::BaseASTNode& node,
                                const std::string& valueField);

// Tier B: `value as T` - the payload of the alternative recorded for `node`,
// after a tag check that calls the language's `typeErrorFn(i64 activeTag,
// i64 expectedTag)` on a mismatch. An ARC payload is retained into an owned
// temporary, so the projection never consumes the union.
void impl_lower_tagged_union_as(LoweringContext& C,
                                const ::bucle::ast::BaseASTNode& node,
                                const std::string& valueField,
                                const std::string& typeErrorFn);

// B3b Stage A (element-ARC): ensure a per-type element-ARC witness function
//   void __arc_elem_witness_<T>(i64 op, i8* slot)   (op 0 copy-in / 1 retain / 2 destroy)
// exists in the module (emit-once by name) for an inline aggregate element type
// that transitively owns ARC references. op 0 copy-in retains `string` leaves and
// deep-clones collection and sparse leaves (via `dynarrayCloneFn`/`listCloneFn`
// and the others; a kind whose name is null is retained instead); op 1 retains
// every leaf; op 2 releases every leaf; nested aggregates recurse. Returns the
// witness function name for the caller to take its address (fn_addr) and store into
// a `dynarray`/`list` element descriptor; returns "" when `semTy` is not an
// ARC-owning aggregate. Tier B — the clone helper names and the container marker
// that consumes the address are the language's concern.
std::string impl_ensure_aggregate_elem_witness(
    LoweringContext& C,
    const ::bucle::sem::Type* semTy,
    const char* dynarrayCloneFn,
    const char* listCloneFn,
    const char* setCloneFn = nullptr,
    const char* mapCloneFn = nullptr,
    const char* taggedUnionCopyinFn = nullptr,
    const char* taggedUnionRetainFn = nullptr,
    const char* taggedUnionDestroyFn = nullptr,
    const char* sparseArrayCloneFn = nullptr,
    const char* sparseMatrixCloneFn = nullptr);

// BUCHAR/1-77: ensure the element witness of a bare pointer element that no
// fixed runtime witness covers, such as a sparse value:
//   void __arc_ptr_elem_witness_<cloneFn>(i64 op, i8* slot)
// op 0 copies the element in through `cloneFn` (a null slot is left alone),
// op 1 retains it, op 2 releases it. Returns the witness name, or "" when
// `cloneFn` is empty. Tier B: the clone name is the language's.
std::string impl_ensure_pointer_elem_witness(LoweringContext& C,
                                             const std::string& cloneFn);

// BUCHAR-5-5 (S-2): per-type set key witness. Emits (emit-once, at BIR level like
// impl_ensure_aggregate_elem_witness) a function
//   __set_key_witness_<T>(i64 op, i8* a, i8* b) -> i64
// where op 0 hashes the key at `a` (ignoring `b`) and op 1 returns 1/0 for the
// structural equality of the keys at `a` and `b`. The structural walk is generic
// (Tier B); leaf runtime fn names arrive via SetKeyRuntimeFns. The caller takes the
// returned name's address (fn_addr) and passes it to `buchar_set_new`.
//
// Returns the witness fn name, or "" when `semTy` is not a supported key type.
// S-2 supports Integer + String + fixed-layout aggregates (Record/Tuple/StaticArray)
// of those; list/dynarray leaves are S-2b (supply the *With names then); float is a
// sem-level SG1 error (S-3); Boolean/Char/Byte scalar leaves are a deferred gap.
struct SetKeyRuntimeFns {
  const char* stringHash = nullptr;   // (i8*) -> i64
  const char* stringEq   = nullptr;   // (i8*, i8*) -> i64
  // S-2b collection-leaf recursion (unused in S-2):
  const char* listHashWith     = nullptr;  // (i8* list, i8* elemWitness) -> i64
  const char* listEqWith       = nullptr;  // (i8* a, i8* b, i8* elemWitness) -> i64
  const char* dynarrayHashWith = nullptr;
  const char* dynarrayEqWith   = nullptr;
  // BUCHAR/5-38: an arbitrary-precision integer leaf, hashed and compared by
  // value through the language's runtime, since equal values may live in two
  // different blocks.
  const char* bigintHash = nullptr;  // (i8*) -> i64
  const char* bigintEq   = nullptr;  // (i8*, i8*) -> i64
};
std::string impl_ensure_set_key_witness(
    LoweringContext& C,
    const ::bucle::sem::Type* semTy,
    const SetKeyRuntimeFns& fns);

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/1-18E: `.bud` serialization — the descriptor and the per-type witness.
//
// Both live here, and they must: a descriptor and a witness are two renderings
// of ONE walk over a type, and a payload only matches its own schema while they
// agree node for node and in the same preorder. Splitting them across trees is
// how they drift, and the failure mode is silent.
//
// Core owns them because the `.bud` format is BUCLE's (DG-1-18-I) and because
// almost every node is pure layout it already computes: scalars, `string[n]`,
// records, tuples and static arrays are `bir_type` plus a GEP, exactly as
// emit_aggregate_arc_walk walks them, and a heap `string` is neutral through
// the five-function ARC-string adapter of bucle_rt_string.h. A language that
// adds no heap collection — PASCALLI, whose `set-of` is a value bitset and so a
// dense leaf, or BUBAS — acquires `.bud` across its whole type vocabulary by
// passing an empty BudRuntimeFns.
//
// The three kinds core cannot walk on its own are a language's heap
// collections, and they arrive Tier B: the names below are the language's OWN
// existing runtime symbols, not a protocol it has to implement, and the one
// piece of genuine policy — which slot state means occupied — is a parameter
// rather than a constant baked into core.
struct BudRuntimeFns {
  // A counted sequence with O(1) element addressing, rebuilt by append.
  const char* listLen     = nullptr;   // (i8* list) -> i64
  const char* listElemAddr= nullptr;   // (i8* list, i64 index) -> i8*
  const char* listClear   = nullptr;   // (i8* list)
  const char* listReserve = nullptr;   // (i8* list, i64 minCapacity)
  const char* listAppend  = nullptr;   // (i8* list, i8* element)
  // A ranked heap array, rebuilt by resizing and then written in place.
  const char* arrayLen      = nullptr; // (i8* arr) -> i64
  const char* arrayFlatAddr = nullptr; // (i8* arr, i64 flat) -> i8*
  const char* arrayExtent   = nullptr; // (i8* arr, i64 axis) -> i64
  // (i8* arr, i64* shape, void(*construct)(i8* slot)) - the third argument is
  // the language's per-element-type constructor for the slots a growth
  // exposes (BUCHAR/1-33); this walk passes null and overwrites them all.
  const char* arrayResizeNd = nullptr;
  // A keyed hash table, iterated by slot probe and rebuilt by insertion.
  const char* setLen       = nullptr;  // (i8* set) -> i64
  const char* setCapacity  = nullptr;  // (i8* set) -> i64
  const char* setSlotState = nullptr;  // (i8* set, i64 slot) -> i64
  const char* setSlotKey   = nullptr;  // (i8* set, i64 slot) -> i8*
  const char* setAdd       = nullptr;  // (i8* set, i8* key) -> i64
  const char* setClear     = nullptr;  // (i8* set)
  // The slot state that means "occupied". A language's hash-table encoding is
  // its own, so it is stated here rather than assumed to be 1.
  long long   setOccupiedState = 1;
  // A keyed hash table with a second parallel run: the set's probe, plus a
  // value beside each key. BUCHAR/1-36.
  //
  // `mapPut` is INSERT-OR-REPLACE and must not be a strict insert. The format
  // admits a repeated key and states that the last occurrence wins, so a
  // reader that used a strict insert would fail - or, in the language whose
  // runtime prompted the rule, abort the process - on a file this container
  // promises to load (DG-1-36-C).
  const char* mapLen       = nullptr;  // (i8* map) -> i64
  const char* mapCapacity  = nullptr;  // (i8* map) -> i64
  const char* mapSlotState = nullptr;  // (i8* map, i64 slot) -> i64
  const char* mapSlotKey   = nullptr;  // (i8* map, i64 slot) -> i8*
  const char* mapSlotValue = nullptr;  // (i8* map, i64 slot) -> i8*
  const char* mapPut       = nullptr;  // (i8* map, i8* key, i8* value) -> i64
  const char* mapClear     = nullptr;  // (i8* map)
  const char* mapReserve   = nullptr;  // (i8* map, i64 pairs)
  // The slot state meaning "occupied" for the map, stated separately because a
  // language may encode its two tables differently.
  long long   mapOccupiedState = 1;

  // Construct an EMPTY, fully formed collection of `collectionTy` and answer
  // its handle.
  //
  // The one operation in this block that is a callback rather than a name, and
  // the reason is worth stating: making a collection is not `new(elemSize)`. It
  // is `new` followed by marking the element's ARC discipline — retain for a
  // string, deep-clone for a nested collection, a per-type witness for an
  // inline aggregate that owns one — and that dispatch is the language's own
  // policy, not a symbol core can name. A collection built without it is a
  // collection that never releases what it holds, which is a leak rather than a
  // crash and so is exactly the kind of defect that survives review.
  //
  // Every other part of the walk is a name. This is the seam where a compiled
  // walker has to ask the language to build something rather than to do
  // something, and it is deliberately the only one.
  std::function<::bucle::bir::ValueId(LoweringContext&,
                                      const ::bucle::sem::Type*)> makeEmpty;

  // Release the ARC content of one value of `ty` held at `slot`.
  //
  // Every collection insertion needs it: an append and an add both COPY IN,
  // taking their own reference, so the staging slot the walk built the element
  // in still owns one afterwards. Without this that reference leaks.
  std::function<void(LoweringContext&, const ::bucle::sem::Type*,
                     ::bucle::bir::ValueId)> destroyValue;
};

// Does a scalar element move as RAW BYTES in a `.bud` payload?
//
// True exactly when the format's canonical encoded width for the element's code
// is its in-memory width, which is what makes a run of them a contiguous run of
// its own encoding. False for a composite, and false for a scalar whose two
// widths disagree - a language holding a one-byte-encoded character in eight
// bytes, say - which must be walked and converted per element instead.
//
// Exported because the strategy is selected in two places that must not
// disagree: the language chooses the entry point at the call site, and this
// container refuses a descriptor that reaches the wrong one. The widths are the
// FORMAT's, so the answer is core's and a language asks for it rather than
// keeping a second list of scalars in step by hand.
bool impl_bud_scalar_is_dense(const ::bucle::sem::Type* elem);

// Build the `.bud` descriptor block for one type, per
// docs/references/architecture/bud_format_reference.md. False when the type is
// one no descriptor can express (a view, a ref, a resource handle, a function
// value) or when it exceeds the container's node, extent or block ceilings —
// in every case a diagnostic is semantics', and lowering emits nothing.
bool impl_bud_descriptor_block(const ::bucle::sem::Type* semTy,
                               std::string& out);

// Emit one descriptor block as a private constant and answer the address of its
// bytes. Emitted once per distinct block, named by content.
::bucle::bir::ValueId impl_bud_descriptor_addr(LoweringContext& C,
                                              const std::string& bytes);

// Emit `void __bud_witness_<T>(i64 op, i8* slot, i8* walk)` — op 0 writes, 1
// reads — and answer its name, or "" when `semTy` has no descriptor. The third
// instance of the per-type witness pattern, after the ARC element witness and
// the set key witness, and it shares their mangling.
std::string impl_ensure_bud_witness(LoweringContext& C,
                                    const ::bucle::sem::Type* semTy,
                                    const BudRuntimeFns& fns);

void impl_lower_sequence_stmts(LoweringContext& C,
                               const ::bucle::ast::BaseASTNode& node,
                               const std::string& sequenceField);

// writeFns:   (type-name, write-fn-name) pairs for builtin write/writeln dispatch.
// readFns:    (type-name, read-fn-name)  pairs for builtin read/readln dispatch.
// builtinFns: (name, fn-name) pairs for string-mutation procedure builtins
//   (keys "Insert", "Delete"); passed to the shared emit_std_function dispatcher.
void impl_lower_call_stmt(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& calleeField,
                          const std::string& argumentsField,
                          const std::vector<std::pair<std::string, std::string>>& writeFns,
                          const std::string& newlineFn,
                          const std::vector<std::pair<std::string, std::string>>& readFns = {},
                          const std::vector<std::pair<std::string, std::string>>& builtinFns = {},
                          bool preferStringViews = true);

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

// Python-style range-based for loop: for varField in rangeField: bodyField
// rangeField is a CallASTNode with callee "range" and 1 or 2 arguments.
void impl_lower_for_range(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& varField,
                          const std::string& rangeField,
                          const std::string& bodyField);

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

// BUCLE/CALLBIND-1 (DG-CALLBIND-A = A1). Declare every subprogram of one
// declaration list before any of their bodies is lowered, so a call to one
// declared further down the file finds it in C.symToFn.
//
// declsHead: the head of the declaration sequence (ITEM/NEXT chain).
// routineDeclNodeTypes: the AST node type names that declare a subprogram in
//   this language — the only language-specific input, which is why this is
//   Tier B (LA2) and the names are supplied from <lang>_lower.json rather than
//   written here.
//
// Each match is handed back to the language's own routine-declaration op with
// C.declareRoutinesOnly set, so the BIR signature is built by the same code
// that builds it for the definition. Nothing else in the list is visited.
void impl_predeclare_routines(
    LoweringContext& C,
    const ::bucle::ast::BaseASTNode* declsHead,
    const std::vector<std::string>& routineDeclNodeTypes);

// runtimeInitFns: list of zero-argument void runtime functions called at program entry
//   before declarations (e.g. ["pascal_strings_init"]).  Empty list = no runtime init.
// routineDeclNodeTypes: see impl_predeclare_routines. Empty list = no pre-pass.
void impl_lower_program(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& declarationsField,
                        const std::string& mainField,
                        const std::vector<std::string>& runtimeInitFns,
                        const std::vector<std::string>& routineDeclNodeTypes);

// implField:  field holding ImplementationSectionASTNode (IMPLEMENTATION).
// initField:  field holding CompoundStatementASTNode for initialization, or empty.
// finalField: field holding CompoundStatementASTNode for finalization, or empty.
// runtimeInitFns: zero-argument void functions called at the start of the unit init section.
// routineDeclNodeTypes: see impl_predeclare_routines. Empty list = no pre-pass.
void impl_lower_unit(LoweringContext& C,
                     const ::bucle::ast::BaseASTNode& node,
                     const std::string& nameField,
                     const std::string& implField,
                     const std::string& initField,
                     const std::string& finalField,
                     const std::vector<std::string>& runtimeInitFns,
                     const std::vector<std::string>& routineDeclNodeTypes);

// routineKind: "Procedure" or "Function".
// returnTypeField: field name for the return type node; empty for procedures.
void impl_lower_routine_decl(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& routineKind,
                             const std::string& identField,
                             const std::string& parametersField,
                             const std::string& implField,
                             const std::string& returnTypeField);

} // namespace bucle::lower::ops

#endif // BUCLE_LOWERING_OPS_LOWER_OPS_HPP
