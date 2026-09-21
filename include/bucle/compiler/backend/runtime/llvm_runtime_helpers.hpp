// =============================================
// File: include/bucle/compiler/backend/runtime/llvm_runtime_helpers.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering
//
// Shared LLVM IR helper utilities: CRT function getters, generic struct type
// accessors, and ARC function getters.  These are inline so any translation
// unit that includes this header can call them without linking a separate TU.
// Language-specific runtime files (#include this header) use them to build their
// own LLVM bodies without duplicating the boilerplate.

#ifndef BUCLE_RUNTIME_LLVM_RUNTIME_HELPERS_HPP
#define BUCLE_RUNTIME_LLVM_RUNTIME_HELPERS_HPP

#include <llvm/IR/Constants.h>
#include <llvm/IR/DerivedTypes.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/GlobalVariable.h>
#include <llvm/IR/IRBuilder.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Type.h>

#include <initializer_list>

namespace bucle::runtime {

inline llvm::Function* getOrCreatePrintf(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* F = M.getFunction("printf")) return F;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* FT = llvm::FunctionType::get(i32Ty, {i8Ptr}, true);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, "printf", &M);
}

inline llvm::Function* getOrCreateScanf(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* F = M.getFunction("scanf")) return F;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* FT = llvm::FunctionType::get(i32Ty, {i8Ptr}, true);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, "scanf", &M);
}

inline llvm::GlobalVariable* getOrCreateCString(llvm::Module& M,
                                                llvm::LLVMContext& C,
                                                const char* name,
                                                const char* text) {
  if (auto* G = M.getNamedGlobal(name)) return G;
  auto bytes = llvm::ConstantDataArray::getString(C, text, true);
  auto* arrTy = bytes->getType();
  auto* G = new llvm::GlobalVariable(
    M, arrTy, true, llvm::GlobalValue::PrivateLinkage, bytes, name);
  G->setUnnamedAddr(llvm::GlobalValue::UnnamedAddr::Global);
  G->setAlignment(llvm::MaybeAlign(1));
  return G;
}

inline llvm::Value* cStringPtr(llvm::IRBuilder<>& B, llvm::GlobalVariable* G) {
  auto& C = B.getContext();
  auto* zero32 = llvm::ConstantInt::get(llvm::Type::getInt32Ty(C), 0);
  return B.CreateInBoundsGEP(G->getValueType(), G, {zero32, zero32});
}

inline llvm::Function* getOrCreateStrFn(llvm::Module& M, llvm::LLVMContext& C,
                                        const char* name,
                                        llvm::Type* retTy,
                                        std::initializer_list<llvm::Type*> params) {
  if (auto* F = M.getFunction(name)) return F;
  auto* FT = llvm::FunctionType::get(retTy, llvm::ArrayRef<llvm::Type*>(params), false);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, name, &M);
}

inline llvm::Function* getOrCreateMalloc(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "malloc", ptrTy, {llvm::Type::getInt64Ty(C)});
}

inline llvm::Function* getOrCreateFree(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "free", llvm::Type::getVoidTy(C), {ptrTy});
}

inline llvm::Function* getOrCreateMemcpy(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "memcpy", ptrTy, {ptrTy, ptrTy, llvm::Type::getInt64Ty(C)});
}

inline llvm::Function* getOrCreateMemmove(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "memmove", ptrTy, {ptrTy, ptrTy, llvm::Type::getInt64Ty(C)});
}

inline llvm::Function* getOrCreateRealloc(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "realloc", ptrTy, {ptrTy, llvm::Type::getInt64Ty(C)});
}

// Helper: declare a (f64)->f64 C math function if not yet present.
inline llvm::Function* getOrCreateF64Fn(llvm::Module& M, llvm::LLVMContext& C,
                                        const char* name) {
  if (auto* F = M.getFunction(name)) return F;
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* FT = llvm::FunctionType::get(f64Ty, {f64Ty}, false);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, name, &M);
}

// ARC struct type accessors — shared between PASCALLI and BUBAS runtime setup.
inline llvm::StructType* getBucleArcHeaderStructTy(llvm::LLVMContext& C) {
  if (auto* ty = llvm::StructType::getTypeByName(C, "BucleArcHeader")) return ty;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  return llvm::StructType::create(C, {i64Ty, i32Ty, i32Ty}, "BucleArcHeader");
}

inline llvm::StructType* getBucleArcTypeDescStructTy(llvm::LLVMContext& C) {
  if (auto* ty = llvm::StructType::getTypeByName(C, "BucleArcTypeDesc")) return ty;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return llvm::StructType::create(C, {ptrTy, i64Ty, ptrTy, ptrTy, ptrTy, ptrTy},
                                  "BucleArcTypeDesc");
}

// BUCLE/RUNTIME-4: the shared heap-string payload, for a language whose string
// runtime is still IRBuilder. { i64 len, i64 cap, i8* data } — the same layout
// src/compiler/backend/runtime/fragments/bucle_rt_string.h states for a C
// fragment, and that header is the authority this one must track.
//
// The layout is shared; the type is not. Each language keeps its own ARC type
// descriptor, destructor, and public symbol names, so a PASCALLI string and a
// BUCHAR string stay distinct ARC types with identical payloads.
inline llvm::StructType* getBucleStringStructTy(llvm::LLVMContext& C) {
  if (auto* ty = llvm::StructType::getTypeByName(C, "BucleString")) return ty;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return llvm::StructType::create(C, {i64Ty, i64Ty, ptrTy}, "BucleString");
}

// ARC function getters — used by language runtime setup and by core ARC definers.
inline llvm::Function* getOrCreateBucleArcAlloc(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "bucle_arc_alloc", ptrTy, {llvm::Type::getInt32Ty(C)});
}

inline llvm::Function* getOrCreateBucleArcRetain(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "bucle_arc_retain", ptrTy, {ptrTy});
}

inline llvm::Function* getOrCreateBucleArcRelease(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "bucle_arc_release", llvm::Type::getVoidTy(C), {ptrTy});
}

inline llvm::Function* getOrCreateBucleArcRegisterType(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "bucle_arc_register_type", llvm::Type::getInt32Ty(C), {ptrTy});
}

} // namespace bucle::runtime

#endif // BUCLE_RUNTIME_LLVM_RUNTIME_HELPERS_HPP
