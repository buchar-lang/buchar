// =============================================
// File: languages\buchar\lowering\src\buchar_runtime.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/lowering/runtime.hpp>

#include <bucle/compiler/backend/runtime/llvm_runtime.hpp>
#include <bucle/compiler/backend/runtime/llvm_runtime_helpers.hpp>
#include <bucle/compiler/backend/runtime/runtime_fragment.hpp>

// BUCHAR/5-8b, on the BUCLE/RUNTIME-2 mechanism: the linear-algebra kernels are
// compiled from C to bitcode by the build (CMake target
// bucle_fragment_buchar_linalg_rt) and embedded here. Selecting, linking and
// internalizing them is bucle::runtime::linkRequiredRuntimeFragments; this file
// only says which symbols the fragment answers for.
#include "embedded_buchar_linalg_rt.hpp"

// BUCHAR/7-2B2, 7-2C, 7-2C2: persistent symbolic-analysis and numeric-factor
// resources, and one fragment per solver backend behind their internal vtable.
#include "embedded_buchar_direct_rt.hpp"
#include "embedded_buchar_direct_structure_rt.hpp"
#include "embedded_buchar_direct_dense_rt.hpp"
#include "embedded_buchar_direct_lu_rt.hpp"
#include "embedded_buchar_direct_chol_rt.hpp"
#include "embedded_buchar_direct_provider_rt.hpp"

// BUCLE/RUNTIME-5, on the same mechanism: the scalar, complex and string
// runtime, compiled from C to bitcode by the build (targets
// bucle_fragment_buchar_{rt,complex_rt,string_rt}).
#include "embedded_buchar_rt.hpp"
#include "embedded_buchar_complex_rt.hpp"
#include "embedded_buchar_string_rt.hpp"
#include "embedded_buchar_variant_rt.hpp"

// BUCHAR/5-38: the arbitrary-precision integer, one closure of its own.
#include "embedded_buchar_bigint_rt.hpp"

// BUCLE/RUNTIME-6: the collections. Two more fragments, and with them the last
// runtime algorithm leaves this file.
#include "embedded_buchar_collections_rt.hpp"
#include "embedded_buchar_sparse_rt.hpp"

// BUCHAR/1-39: the socket boxes over BUCLE/NETWORKING's eleven entry points.
#include "embedded_buchar_net_rt.hpp"

namespace bucle::runtime {
namespace {

// ─────────────────────────────────────────────────────────────────────────────
// The BUCHAR runtime is five C fragments now, registered below:
//
//   buchar_rt.c              print, rounding, abs and the eight error reporters
//                            - nothing that knows a payload
//   buchar_complex_rt.c      complex numeric builtins, print, division and
//                            integer power, one closure of its own
//   buchar_bigint_rt.c       the arbitrary-precision integer, another closure
//                            of its own (BUCHAR/5-38)
//   buchar_string_rt.c       the whole BucharString closure, the two cast pairs,
//                            format_quantity, input, and the five
//                            bucle_string_arc_* adapters BUCLE's shared string
//                            algorithms reach a BUCHAR string through
//   buchar_collections_rt.c  dynarray, list, set and assoc - one cluster, because
//                            the element-witness markers make them a cycle
//   buchar_sparse_rt.c       the COO and CSR sparse pair, which shares nothing
//                            with that cycle
//
// RUNTIME-5 took the scalar and string surface and the ordering rules that
// governed it; RUNTIME-6 took the rest, and with it the fixpoint loop that used
// to stand where materializeBucharRuntime now stands. That loop existed because
// the collection definers referenced each other on demand across layers - a
// `list[dynarray[...]]` marker pulled in the dynarray clone, which pulled in the
// whole dynarray sub-runtime - so a single ordered pass could leave a
// late-declared body unfilled. A translation unit has no such problem, which is
// the campaign's whole argument.
//
// What is left is the element-ARC layer, and it stays by the concept's section
// 6: a witness is per-element-type glue rather than a runtime algorithm, and the
// aggregate case is already emitted per type by lowering. The collection
// fragment declares these nine symbols and calls them; the definers below fill
// them after the fragment link, which is the mixed fragment/IRBuilder assembly
// the mechanism exists for.
//
// A collection's `elemDesc` field holds a per-element-type **witness function
// pointer** (NULL = POD):
//     void witness(i64 op, i8* slot)
// dispatching the element's ownership discipline by `op`:
//   op 0  COPYIN  — value copy-in (string: retain; collection: deep clone;
//                   aggregate: field-walk retain/clone). Applied when an element
//                   enters the container or a container is cloned.
//   op 1  RETAIN  — shallow retain / move-balance (bump each ARC leaf refcount,
//                   never clone); used by resize to move survivors before the
//                   old buffer is released.
//   op 2  DESTROY — release each ARC leaf; used by destructor / resize drop /
//                   remove / pop. For a pointer element this is a plain release;
//                   for an inline aggregate element it walks the ARC fields.
// This single-function-per-type form (rather than a `{copyin,destroy}` table
// global) is what BIR can emit: BIR globals take only scalar initialisers, but a
// function's address is available via fn_addr — so an aggregate element gets a
// per-type witness emitted at lowering (B3b Stage A) with the same op contract.
// ─────────────────────────────────────────────────────────────────────────────

// The witness function type `void(i64 op, i8* slot)` used for indirect calls
// through `elemDesc`.
static llvm::FunctionType* witnessFnTy(llvm::LLVMContext& C) {
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return llvm::FunctionType::get(llvm::Type::getVoidTy(C), {i64Ty, ptrTy}, false);
}

// Parameterised pointer-element witness body (slot = address of the element
// pointer): p = *(i8**)slot; op 0 → *(i8**)slot = copyinOp(p) (retain for a
// shared-immutable `string`, deep clone for a value collection); op 1 →
// bucle_arc_retain(p); op 2 → bucle_arc_release(p). Materialised only if
// declared — which, since RUNTIME-6, means only if the collection fragment was
// linked, because the markers that name these live in it.
static void defineElemWitnessPtr(llvm::Module& M, const char* name,
                                 const char* copyinOpFnName) {
  llvm::Function* W = M.getFunction(name);
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* opTy  = llvm::FunctionType::get(ptrTy, {ptrTy}, false);
  auto* copyinF = llvm::cast<llvm::Function>(
      M.getOrInsertFunction(copyinOpFnName, opTy).getCallee());
  auto* retainF  = getOrCreateBucleArcRetain(M, C);
  auto* releaseF = getOrCreateBucleArcRelease(M, C);
  auto* op   = W->getArg(0);
  auto* slot = W->getArg(1);
  auto* entry   = llvm::BasicBlock::Create(C, "entry",   W);
  auto* bCopyin = llvm::BasicBlock::Create(C, "copyin",  W);
  auto* bRetain = llvm::BasicBlock::Create(C, "retain",  W);
  auto* bDestr  = llvm::BasicBlock::Create(C, "destroy", W);
  auto* ret     = llvm::BasicBlock::Create(C, "ret",     W);
  llvm::IRBuilder<> B(entry);
  auto* p  = B.CreateLoad(ptrTy, slot, "p");
  auto* sw = B.CreateSwitch(op, ret, 3);
  sw->addCase(llvm::ConstantInt::get(i64Ty, 0), bCopyin);
  sw->addCase(llvm::ConstantInt::get(i64Ty, 1), bRetain);
  sw->addCase(llvm::ConstantInt::get(i64Ty, 2), bDestr);
  B.SetInsertPoint(bCopyin);
  B.CreateStore(B.CreateCall(copyinF, {p}, "cp"), slot);
  B.CreateBr(ret);
  B.SetInsertPoint(bRetain);
  B.CreateCall(retainF, {p});
  B.CreateBr(ret);
  B.SetInsertPoint(bDestr);
  B.CreateCall(releaseF, {p});
  B.CreateBr(ret);
  B.SetInsertPoint(ret);
  B.CreateRetVoid();
}

// The five fixed pointer-element witnesses. `bucle_arc_retain` returns the same
// pointer (refcount++); the four clones return a fresh independent object and
// are defined by the collection fragment, which was linked before this runs.
static void defineBucharElemWitnessFnsIfNeeded(llvm::Module& M) {
  defineElemWitnessPtr(M, "buchar_elem_witness_string",   "bucle_arc_retain");
  defineElemWitnessPtr(M, "buchar_elem_witness_dynarray", "buchar_dynarray_clone");
  defineElemWitnessPtr(M, "buchar_elem_witness_list",     "buchar_list_clone");
  defineElemWitnessPtr(M, "buchar_elem_witness_set",      "buchar_set_clone");
  defineElemWitnessPtr(M, "buchar_elem_witness_assoc",    "buchar_assoc_clone");
}

// Emit the guarded-indirect-dispatch body of buchar_arc_elem_{copyin,retain,
// release}(i8* elemDesc, i8* slot): if elemDesc != NULL, call it as the witness
// with the given op; else no-op.
static void defineBucharArcElemDispatch(llvm::Module& M, const char* name,
                                        long long opVal) {
  llvm::Function* W = M.getFunction(name);
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* wty = witnessFnTy(C);
  auto* entry = llvm::BasicBlock::Create(C, "entry", W);
  auto* doBB  = llvm::BasicBlock::Create(C, "do",   W);
  auto* ret   = llvm::BasicBlock::Create(C, "ret",  W);
  llvm::IRBuilder<> B(entry);
  B.CreateCondBr(B.CreateICmpNE(W->getArg(0),
                 llvm::ConstantPointerNull::get(ptrTy)), doBB, ret);
  B.SetInsertPoint(doBB);
  B.CreateCall(wty, W->getArg(0),
               {llvm::ConstantInt::get(i64Ty, opVal), W->getArg(1)});
  B.CreateBr(ret);
  B.SetInsertPoint(ret);
  B.CreateRetVoid();
}

// buchar_arc_elem_copyin(i8* elemDesc, i8* slot) -> void : witness(0, slot)
static void defineBucharArcElemCopyinBodyIfNeeded(llvm::Module& M) {
  defineBucharArcElemDispatch(M, "buchar_arc_elem_copyin", /*op=*/0);
}
// buchar_arc_elem_retain(i8* elemDesc, i8* slot) -> void : witness(1, slot)
static void defineBucharArcElemRetainBodyIfNeeded(llvm::Module& M) {
  defineBucharArcElemDispatch(M, "buchar_arc_elem_retain", /*op=*/1);
}
// buchar_arc_elem_release(i8* elemDesc, i8* slot) -> void : witness(2, slot)
static void defineBucharArcElemReleaseBodyIfNeeded(llvm::Module& M) {
  defineBucharArcElemDispatch(M, "buchar_arc_elem_release", /*op=*/2);
}

// Count-loop variants over `count` elements at data + j*esz, guarded on elemDesc;
// each dispatches the witness with `opVal` (0 copy-in / 2 destroy).
static void defineBucharArcElemsApplyN(llvm::Module& M, const char* name,
                                       long long opVal) {
  llvm::Function* W = M.getFunction(name);
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* wty = witnessFnTy(C);
  // args: (0) elemDesc, (1) data, (2) count, (3) esz
  auto* entry = llvm::BasicBlock::Create(C, "entry", W);
  auto* head  = llvm::BasicBlock::Create(C, "head",  W);
  auto* body  = llvm::BasicBlock::Create(C, "body",  W);
  auto* ret   = llvm::BasicBlock::Create(C, "ret",   W);
  llvm::IRBuilder<> B(entry);
  B.CreateCondBr(B.CreateICmpNE(W->getArg(0),
                 llvm::ConstantPointerNull::get(ptrTy)), head, ret);
  B.SetInsertPoint(head);
  auto* j = B.CreatePHI(i64Ty, 2, "j");
  j->addIncoming(llvm::ConstantInt::get(i64Ty, 0), entry);
  B.CreateCondBr(B.CreateICmpSLT(j, W->getArg(2)), body, ret);
  B.SetInsertPoint(body);
  auto* slot = B.CreateGEP(i8Ty, W->getArg(1),
                           {B.CreateMul(j, W->getArg(3))}, "slot");
  B.CreateCall(wty, W->getArg(0),
               {llvm::ConstantInt::get(i64Ty, opVal), slot});   // indirect
  j->addIncoming(B.CreateAdd(j, llvm::ConstantInt::get(i64Ty, 1)), body);
  B.CreateBr(head);
  B.SetInsertPoint(ret);
  B.CreateRetVoid();
}

// buchar_arc_elems_copyin_n(i8* elemDesc, i8* data, i64 count, i64 esz) -> void
static void defineBucharArcElemsCopyinNBodyIfNeeded(llvm::Module& M) {
  defineBucharArcElemsApplyN(M, "buchar_arc_elems_copyin_n", /*op=*/0);
}
// buchar_arc_elems_release_n(i8* elemDesc, i8* data, i64 count, i64 esz) -> void
static void defineBucharArcElemsReleaseNBodyIfNeeded(llvm::Module& M) {
  defineBucharArcElemsApplyN(M, "buchar_arc_elems_release_n", /*op=*/2);
}

} // namespace

// Called by materializeBuiltinRuntime via registerLanguageRuntime("buchar", ...).
//
// One ordered pass, and no ordering rule to state. The five dispatchers are
// filled before the four witnesses only because that reads in call order: no
// dispatcher names a witness by symbol - it calls through the pointer the
// container carries - and every clone a witness does name is already defined,
// by the collection fragment linked ahead of this.
static void materializeBucharRuntime(llvm::Module& M) {
  defineBucharArcElemCopyinBodyIfNeeded(M);
  defineBucharArcElemRetainBodyIfNeeded(M);
  defineBucharArcElemReleaseBodyIfNeeded(M);
  defineBucharArcElemsCopyinNBodyIfNeeded(M);
  defineBucharArcElemsReleaseNBodyIfNeeded(M);
  defineBucharElemWitnessFnsIfNeeded(M);
}

void registerBucharRuntime() {
  registerLanguageRuntime("buchar", &materializeBucharRuntime);

  // BUCLE/RUNTIME-5: the BUCHAR scalar, string and ARC runtime, as three
  // fragments split along the two boundaries DG-RT-B names. buchar_string_rt.c
  // is every symbol that reads or writes a BucharString payload, so the layout
  // has one C spelling; buchar_complex_rt.c is the div/pow_int closure, which a
  // program without complex arithmetic never links; buchar_rt.c is the rest of
  // the scalar surface, which knows no payload at all.
  //
  // The symbol sets are stated here rather than derived from the bitcode for
  // the reason the linear-algebra list already gives: a symbol that stops being
  // part of the ABI has to be taken off a reviewable line rather than
  // disappearing because a definition moved.
  registerRuntimeFragment(RuntimeFragment{
      "buchar_rt",
      fragments::kBucharRuntimeBitcode,
      fragments::kBucharRuntimeBitcode_size,
      {"buchar_print_i64",       "buchar_print_f64",
       "buchar_print_bool",      "buchar_print_i64_noeol",
       "buchar_print_f64_noeol", "buchar_print_bool_noeol",
       "buchar_print_sep",
       "buchar_print_quantity",  "buchar_print_quantity_noeol",
       "buchar_round_to_i64",    "buchar_trunc_to_i64",
       "buchar_abs_i64",         "buchar_min_i64",
       "buchar_max_i64",
       "buchar_collection_convert_length_error",
       "buchar_narrow_cast_range_error",
       "buchar_sparse_index_error",
       "buchar_sparse_absent_error",
       "buchar_sparse_coord_error",
       // The three linear-algebra reporters lowering traps through. The first
       // two are defined in buchar_rt.c and were absent from this list, which is
       // the omission this list exists to make visible: a program that called a
       // kernel and printed nothing would declare the symbol, find no fragment
       // claiming it, and fail at the link. Every BUCHAR program prints, so it
       // never showed. BUCLE/RUNTIME-7 (7-G) adds the third and closes all
       // three together rather than joining the hazard.
       "buchar_linalg_extent_error",
       "buchar_linalg_status_error",
       "buchar_linalg_empty_error",
       "buchar_linalg_require_no_overlap"}});

  registerRuntimeFragment(RuntimeFragment{
      "buchar_complex_rt",
      fragments::kBucharComplexRuntimeBitcode,
      fragments::kBucharComplexRuntimeBitcode_size,
      {"buchar_print_complex_noeol",
       "buchar_complex_real",
       "buchar_complex_imag",
       "buchar_complex_conj",
       "buchar_complex_arg",
       "buchar_complex_abs",
       "buchar_complex_abs2",
       "buchar_complex_sqrt",
       "buchar_complex_exp",
       "buchar_complex_ln",
       "buchar_complex_sin",
       "buchar_complex_cos",
       "buchar_complex_tan",
       "buchar_complex_div",
       "buchar_complex_pow_int"}});

  // BUCHAR/5-38: `bigint`. Registered ahead of buchar_string_rt because it is
  // that fragment's caller - str() builds through buchar_string_from_literal and
  // bigint(s) reads through the bucle_string_arc_* adapters - and a caller is
  // linked before its callee so one pass binds both.
  registerRuntimeFragment(RuntimeFragment{
      "buchar_bigint_rt",
      fragments::kBucharBigIntRuntimeBitcode,
      fragments::kBucharBigIntRuntimeBitcode_size,
      {"buchar_bigint_init",         "buchar_bigint_from_i64",
       "buchar_bigint_from_u64",     "buchar_bigint_from_decimal",
       "buchar_bigint_from_string",  "buchar_bigint_add",
       "buchar_bigint_sub",          "buchar_bigint_mul",
       "buchar_bigint_div",          "buchar_bigint_mod",
       "buchar_bigint_pow",          "buchar_bigint_neg",
       "buchar_bigint_cmp",          "buchar_bigint_eq",
       "buchar_bigint_hash",         "buchar_bigint_to_i64",
       "buchar_bigint_to_u64",       "buchar_bigint_to_f64",
       "buchar_bigint_print_noeol",  "buchar_bigint_to_str"}});

  registerRuntimeFragment(RuntimeFragment{
      "buchar_string_rt",
      fragments::kBucharStringRuntimeBitcode,
      fragments::kBucharStringRuntimeBitcode_size,
      {"buchar_strings_init",      "buchar_string_alloc",
       "buchar_hash_bytes",
       "buchar_string_arc_destructor",
       "buchar_string_from_literal", "buchar_string_concat",
       "buchar_string_eq",         "buchar_string_length",
       "buchar_string_hash",       "buchar_string_byte_at",
       "buchar_fixed_string_byte_at",
       "buchar_string_slice",
       "buchar_string_reserve",    "buchar_string_ref_insert",
       "buchar_string_ref_delete",
       "buchar_print_string",      "buchar_print_string_noeol",
       "buchar_cast_to_i64",       "buchar_cast_to_f64",
       "buchar_cast_i64_to_str",   "buchar_cast_f64_to_str",
       "buchar_cast_bool_to_str",
       "buchar_complex_to_str",
       "buchar_format_quantity",   "buchar_input",
       "bucle_string_arc_data",    "bucle_string_arc_length",
       "bucle_string_arc_length_address",
       "bucle_string_arc_capacity",
       "bucle_string_arc_from_bytes",
       "bucle_string_arc_reserve"}});

  registerRuntimeFragment(RuntimeFragment{
      "buchar_variant_rt",
      fragments::kBucharVariantRuntimeBitcode,
      fragments::kBucharVariantRuntimeBitcode_size,
      {"buchar_variant_copyin", "buchar_variant_retain",
       "buchar_variant_destroy", "buchar_variant_eq",
       "buchar_variant_typename", "buchar_variant_print_noeol",
       "buchar_variant_type_error"}});

  // BUCLE/RUNTIME-6 plus BUCHAR/1-17: dynarray, list, set and assoc as one
  // fragment. The markers that install an element
  // witness close a cycle through the witnesses themselves - mark_list names the
  // list clone, mark_dynarray names the dynarray clone, and a
  // `list[dynarray[T]]` is an ordinary BUCHAR type - so no cut through the three
  // leaves independently linkable pieces. The markers are here rather than with
  // the witnesses for RUNTIME-5's reason: a marker writes the container's
  // elemDesc field, so it belongs beside the layout.
  registerRuntimeFragment(RuntimeFragment{
      "buchar_collections_rt",
      fragments::kBucharCollectionsRuntimeBitcode,
      fragments::kBucharCollectionsRuntimeBitcode_size,
      {"buchar_dynarray_init",          "buchar_dynarray_new",
       "buchar_dynarray_arc_destructor", "buchar_dynarray_new_shaped",
       "buchar_dynarray_len",
       "buchar_dynarray_capacity",      "buchar_dynarray_dimension",
       "buchar_dynarray_dimension_or",  "buchar_dynarray_append",
       "buchar_dynarray_resize",        "buchar_dynarray_addr1",
       "buchar_dynarray_addr2",         "buchar_dynarray_addr3",
       "buchar_dynarray_addr4",         "buchar_dynarray_flat_addr",
       "buchar_dynarray_data",          "buchar_dynarray_at1",
       "buchar_dynarray_at2",           "buchar_dynarray_at3",
       "buchar_dynarray_at4",
       "buchar_dynarray_clone",         "buchar_dynarray_oob",
       "buchar_dynarray_assign",
       "buchar_dynarray_resize_nd",     "buchar_dynarray_hash_with",
       "buchar_dynarray_eq_with",
       "buchar_dynarray_mark_string",   "buchar_dynarray_mark_dynarray",
       "buchar_dynarray_mark_list",     "buchar_dynarray_mark_set",
       "buchar_dynarray_mark_assoc",
       "buchar_dynarray_mark_witness",
       "buchar_list_init",              "buchar_list_new",
       "buchar_list_arc_destructor",    "buchar_list_len",
       "buchar_list_capacity",          "buchar_list_reserve",
       "buchar_list_oob",               "buchar_list_addr",
       "buchar_list_append",            "buchar_list_append_slot",
       "buchar_list_insert",
       "buchar_list_pop_last",          "buchar_list_pop_at",
       "buchar_list_remove",            "buchar_list_remove_str",
       "buchar_list_remove_variant",    "buchar_list_remove_with",
       "buchar_list_extend",            "buchar_list_reverse",
       "buchar_list_clear",             "buchar_list_clone",
       "buchar_list_assign",
       "buchar_list_hash_with",         "buchar_list_eq_with",
       "buchar_list_mark_string",       "buchar_list_mark_dynarray",
       "buchar_list_mark_list",         "buchar_list_mark_set",
       "buchar_list_mark_assoc",
       "buchar_list_mark_witness",
       "buchar_set_init",               "buchar_set_new",
       "buchar_set_arc_destructor",     "buchar_set_len",
       "buchar_set_capacity",           "buchar_set_slot_state",
       "buchar_set_slot_key",           "buchar_set_rehash",
       "buchar_set_add",                "buchar_set_contains",
       "buchar_set_remove",             "buchar_set_clear",
       "buchar_set_clone",              "buchar_set_assign",
       "buchar_set_mark_string",        "buchar_set_mark_dynarray",
       "buchar_set_mark_list",          "buchar_set_mark_witness",
       "buchar_assoc_init",             "buchar_assoc_new",
       "buchar_assoc_arc_destructor",   "buchar_assoc_len",
       "buchar_assoc_capacity",         "buchar_assoc_slot_state",
       "buchar_assoc_slot_key",         "buchar_assoc_slot_value",
       "buchar_assoc_rehash",           "buchar_assoc_insert",
       "buchar_assoc_put",              "buchar_assoc_contains",
       "buchar_assoc_remove",           "buchar_assoc_value_addr",
       "buchar_assoc_value_addr_paired",
       "buchar_assoc_clear",            "buchar_assoc_clone",
       "buchar_assoc_reserve",          "buchar_assoc_assign",
       // BUCLE/RUNTIME-13. The `.bud` reshape thunk BUCHAR/1-18B added, found
       // unclaimed by check_vocabulary_agreement.py. Lowering takes its ADDRESS
       // - it is handed to bucle_bud_load as a callback rather than called - so
       // it never selected this fragment on its own account, and a program
       // whose only reason to link the collections runtime was a dynarray load
       // would have failed at the JIT with `Symbols not found`. Nothing reached
       // that today because such a program declares a dynarray constructor too,
       // which is luck rather than a property.
       "buchar_bud_reshape_dynarray"}});

  // BUCHAR/5-8a's sparse pair, and a fragment of its own on the sharpest cut
  // this campaign has made: a sparse element is numeric by semantic rule, so
  // neither payload carries an element descriptor, neither needs a witness, and
  // nothing here reaches the collection cycle above or is reached from it. A
  // program that assembles a stiffness matrix links no hash table to do it.
  registerRuntimeFragment(RuntimeFragment{
      "buchar_sparse_rt",
      fragments::kBucharSparseRuntimeBitcode,
      fragments::kBucharSparseRuntimeBitcode_size,
      {"buchar_sparsearray_init",       "buchar_sparsearray_new",
       "buchar_sparsearray_arc_destructor",
       "buchar_sparsearray_set_extent", "buchar_sparsearray_extent",
       "buchar_sparsearray_nnz",        "buchar_sparsearray_clear",
       "buchar_sparsearray_add",        "buchar_sparsearray_clone",
       "buchar_sparsearray_assign",
       "buchar_sparsematrix_init",      "buchar_sparsematrix_new",
       "buchar_sparsematrix_adopt",     "buchar_sparsematrix_arc_destructor",
       "buchar_sparsematrix_extent",    "buchar_sparsematrix_nnz",
       "buchar_sparsematrix_clone",     "buchar_sparsematrix_finalize",
       "buchar_sparsematrix_assign",
       "buchar_sparsematrix_find",      "buchar_sparsematrix_entry_at",
       "buchar_sparsematrix_get",       "buchar_sparsematrix_update",
       "buchar_sparsematrix_replace_values",
       // BUCLE/RUNTIME-13, and the same omission as the collections fragment's:
       // seven `.bud` accessors and reshape thunks whose addresses lowering
       // hands to the container runtime, so none of them ever selected this
       // fragment by being called.
       "buchar_bud_sparsearray_coords", "buchar_bud_sparsearray_values",
       "buchar_bud_sparsematrix_row_offsets",
       "buchar_bud_sparsematrix_col_indices",
       "buchar_bud_sparsematrix_values",
       "buchar_bud_reshape_sparsearray",
       "buchar_bud_reshape_sparsematrix"}});

  // BUCHAR/1-39 - the socket boxes.
  //
  // A cluster of its own for DG-RT-B's reason and one more BUCLE/NETWORKING
  // made specific: since DG-NET-C a fragment may carry a host library onto the
  // program's link line, and this is the only BUCHAR cluster that reaches one.
  // Folded into any other fragment, a program that acquired that fragment on an
  // unrelated cluster's back would acquire a ws2_32 import with it.
  //
  // Its closure is exactly these seventeen: every socket operation goes through
  // a bucle_net_* entry point, every allocation through a checked door, and the
  // only other fragment it names is the string one, for the two text transfers.
  registerRuntimeFragment(RuntimeFragment{
      "buchar_net_rt",
      fragments::kBucharNetRuntimeBitcode,
      fragments::kBucharNetRuntimeBitcode_size,
      {"buchar_net_init",          "buchar_net_socket_arc_destructor",
       "buchar_net_listen",        "buchar_net_accept",
       "buchar_net_status",        "buchar_net_port",
       "buchar_net_is_open",       "buchar_net_os_error",
       "buchar_net_clear_status",  "buchar_net_close",
       "buchar_net_shutdown",      "buchar_net_set_blocking",
       "buchar_net_receive",       "buchar_net_send",
       "buchar_net_receive_text",  "buchar_net_send_text",
       "buchar_net_status_text"}});

  // BUCHAR/5-8b's kernels, as a BUCLE/RUNTIME-2 fragment - the list this one set
  // the precedent for.
  registerRuntimeFragment(RuntimeFragment{
      "buchar_linalg_rt",
      fragments::kBucharLinalgBitcode,
      fragments::kBucharLinalgBitcode_size,
      {"buchar_linalg_matvec_f64",    "buchar_linalg_matvec_i64",
       "buchar_linalg_matmul_f64",    "buchar_linalg_matmul_i64",
       "buchar_linalg_axpby_f64",     "buchar_linalg_axpby_i64",
       "buchar_linalg_scale_f64",     "buchar_linalg_scale_i64",
       "buchar_linalg_divide_f64",    "buchar_linalg_divide_i64",
       "buchar_linalg_spmv_f64",      "buchar_linalg_spmv_i64",
       "buchar_linalg_spmvt_f64",     "buchar_linalg_spmvt_i64",
       "buchar_linalg_sptranspose_f64", "buchar_linalg_sptranspose_i64",
       "buchar_linalg_sptrsv_lower_f64",
       "buchar_linalg_sptrsv_unit_lower_f64",
       "buchar_linalg_sptrsv_diagonal_f64",
       "buchar_linalg_sptrsv_upper_f64",
       "buchar_linalg_sptrsv_lower_transpose_f64",
       "buchar_linalg_sptrsv_unit_lower_transpose_f64",
       "buchar_linalg_sptrsv_diagonal_transpose_f64",
       "buchar_linalg_sptrsv_upper_transpose_f64",
       "buchar_linalg_ilu0_f64",      "buchar_linalg_ic0_f64",
       "buchar_linalg_ilu0_apply_f64", "buchar_linalg_ic0_apply_f64",
       "buchar_linalg_sppermute_rows_f64",
       "buchar_linalg_sppermute_rows_i64",
       "buchar_linalg_sppermute_columns_f64",
       "buchar_linalg_sppermute_columns_i64",
       "buchar_linalg_inverse_permutation_i64",
       "buchar_linalg_spscale_rows_f64",
       "buchar_linalg_spscale_rows_i64",
       "buchar_linalg_spscale_columns_f64",
       "buchar_linalg_spscale_columns_i64",
       "buchar_linalg_spadd_f64",     "buchar_linalg_spmm_f64",
       "buchar_linalg_spscale_f64", "buchar_linalg_spdivide_f64",
       "buchar_linalg_dot_f64",       "buchar_linalg_dot_i64",
       "buchar_linalg_norm_f64",      "buchar_linalg_norm_i64",
       "buchar_linalg_outer_f64",     "buchar_linalg_outer_i64",
       "buchar_linalg_transpose_f64", "buchar_linalg_transpose_i64",
       "buchar_linalg_hadamard_f64",  "buchar_linalg_hadamard_i64",
       "buchar_linalg_axpy_f64",      "buchar_linalg_axpy_i64",
       "buchar_linalg_fill_f64",      "buchar_linalg_fill_i64",
       "buchar_linalg_copy_f64",      "buchar_linalg_copy_i64",
       "buchar_linalg_sum_f64",       "buchar_linalg_sum_i64",
       "buchar_linalg_min_f64",       "buchar_linalg_min_i64",
       "buchar_linalg_max_f64",       "buchar_linalg_max_i64",
       // BUCHAR/1-76: the unsigned twins of the three reductions whose answer
       // depends on the element's top bit.
       "buchar_linalg_norm_u64",      "buchar_linalg_min_u64",
       "buchar_linalg_max_u64",
       // BUCLE/RUNTIME-7 (7-K): the elementwise map family. Sixteen names for
       // fifteen builtins - only `abs` has an integer twin, magnitude being the
       // one member whose per-element form already accepts an int.
       "buchar_linalg_sqrt_f64",      "buchar_linalg_abs_f64",
       "buchar_linalg_abs_i64",       "buchar_linalg_floor_f64",
       "buchar_linalg_ceil_f64",      "buchar_linalg_sin_f64",
       "buchar_linalg_cos_f64",       "buchar_linalg_tan_f64",
       "buchar_linalg_asin_f64",      "buchar_linalg_acos_f64",
       "buchar_linalg_atan_f64",      "buchar_linalg_exp_f64",
       "buchar_linalg_ln_f64",        "buchar_linalg_log10_f64",
       "buchar_linalg_expm1_f64",     "buchar_linalg_log1p_f64",
       // BUCHAR/1-3G: tagged inputs widen on load; every c128 output is the
       // fixed inline pair selected by the semantic domain join.
       "buchar_linalg_matvec_c128",   "buchar_linalg_matmul_c128",
       "buchar_linalg_axpby_c128",    "buchar_linalg_scale_c128",
       "buchar_linalg_divide_c128",   "buchar_linalg_dot_c128",
       "buchar_linalg_norm_c128",     "buchar_linalg_outer_c128",
       "buchar_linalg_transpose_c128", "buchar_linalg_hadamard_c128",
       "buchar_linalg_axpy_c128",     "buchar_linalg_fill_c128",
       "buchar_linalg_copy_c128",     "buchar_linalg_spmv_c128",
       "buchar_linalg_spmvt_c128",    "buchar_linalg_sptranspose_c128",
       "buchar_linalg_spadd_c128",    "buchar_linalg_spmm_c128",
       "buchar_linalg_spscale_c128",  "buchar_linalg_spdivide_c128"}});

  // BUCHAR/7-2C2 - the direct solver, one fragment per backend behind the
  // vtable, and the private header DG-LA4-A admitted to make that possible.
  //
  // THE DISPATCHER IS REGISTERED FIRST, AND THE ORDER IS LOAD-BEARING, for the
  // reason bucle_bud_rt is registered before bucle_io_rt: a fragment is linked
  // only when the module ALREADY declares one of its provided symbols, and
  // linkRequiredRuntimeFragments walks this registry once per call. The
  // dispatcher is what declares the four accessors, so with the backends first
  // their pass would run before anything had asked for them and decline. It
  // would be rescued by the next of materializeBuiltinRuntime's three linker
  // passes, which is precisely why the order matters more than it looks:
  // registered this way the whole cluster links in one pass and nothing depends
  // on how many passes there happen to be.
  //
  // Each backend fragment provides exactly one symbol, its vtable accessor.
  // `provides` is the selection key, so that one symbol is what pulls the
  // backend in - and an omission here would link cleanly and fail only when a
  // program factored something, as a JIT `Symbols not found`.
  registerRuntimeFragment(RuntimeFragment{
      "buchar_direct_rt",
      fragments::kBucharDirectBitcode,
      fragments::kBucharDirectBitcode_size,
      {"buchar_direct_analysis_arc_destructor",
       "buchar_direct_factor_arc_destructor",
       "buchar_direct_init",
       "buchar_direct_analyze",
       "buchar_direct_factor",
       "buchar_direct_solve"}});

  registerRuntimeFragment(RuntimeFragment{
      "buchar_direct_structure_rt",
      fragments::kBucharDirectStructureBitcode,
      fragments::kBucharDirectStructureBitcode_size,
      {"buchar_direct_structure_pattern"}});

  registerRuntimeFragment(RuntimeFragment{
      "buchar_direct_dense_rt",
      fragments::kBucharDirectDenseBitcode,
      fragments::kBucharDirectDenseBitcode_size,
      {"buchar_direct_dense_backend"}});

  registerRuntimeFragment(RuntimeFragment{
      "buchar_direct_lu_rt",
      fragments::kBucharDirectLuBitcode,
      fragments::kBucharDirectLuBitcode_size,
      {"buchar_direct_lu_backend"}});

  registerRuntimeFragment(RuntimeFragment{
      "buchar_direct_chol_rt",
      fragments::kBucharDirectCholBitcode,
      fragments::kBucharDirectCholBitcode_size,
      {"buchar_direct_chol_backend"}});

  // BUCHAR/7-2D. Three provided symbols rather than one, because this backend
  // is reached two ways: the dispatcher calls its vtable accessor like any
  // other backend's, and it also calls `acquire` and `record_bytes` directly,
  // from select_backend and from the staging path. All three must be here - an
  // omitted `provides` entry links cleanly and fails only when a program
  // actually asks for a provider, as a JIT `Symbols not found`.
  registerRuntimeFragment(RuntimeFragment{
      "buchar_direct_provider_rt",
      fragments::kBucharDirectProviderBitcode,
      fragments::kBucharDirectProviderBitcode_size,
      {"buchar_direct_provider_backend",
       "buchar_direct_provider_acquire",
       "buchar_direct_provider_record_bytes"}});
}

} // namespace bucle::runtime
