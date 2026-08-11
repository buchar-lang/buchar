// =============================================
// File: src\compiler\backend\runtime\fixed_string_runtime.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/backend/runtime/fixed_string_runtime.hpp>

#include <bucle/compiler/backend/runtime/llvm_runtime_helpers.hpp>

#include <llvm/IR/Constants.h>
#include <llvm/IR/DerivedTypes.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/IRBuilder.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Type.h>

namespace bucle::runtime {
namespace {

llvm::Value* fixed_data(llvm::IRBuilder<>& builder, llvm::Value* stringPtr) {
  auto* i8Ty = llvm::Type::getInt8Ty(builder.getContext());
  auto* i64Ty = llvm::Type::getInt64Ty(builder.getContext());
  return builder.CreateGEP(i8Ty, stringPtr, llvm::ConstantInt::get(i64Ty, 4));
}

llvm::Value* fixed_length_address(llvm::IRBuilder<>& builder,
                                  llvm::Value* stringPtr) {
  auto* i32Ptr = llvm::PointerType::get(
      llvm::Type::getInt32Ty(builder.getContext()), 0);
  return builder.CreatePointerCast(stringPtr, i32Ptr);
}

llvm::Function* declared_function(llvm::Module& module,
                                  const std::string& name) {
  return name.empty() ? nullptr : module.getFunction(name);
}

llvm::Function* get_or_create_capacity_error(
    llvm::Module& module, const FixedStringRuntimeNames& names) {
  if (names.capacityError.empty()) return nullptr;
  auto& context = module.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(context);
  auto* fnTy = llvm::FunctionType::get(
      llvm::Type::getVoidTy(context), {i64Ty, i64Ty}, false);
  return llvm::cast<llvm::Function>(
      module.getOrInsertFunction(names.capacityError, fnTy).getCallee());
}

void emit_capacity_check(llvm::IRBuilder<>& builder, llvm::Function& wrapper,
                         llvm::Value* length, llvm::Value* capacity,
                         const FixedStringRuntimeNames& names) {
  llvm::Function* error = get_or_create_capacity_error(*wrapper.getParent(), names);
  if (!error) return;
  auto* copyBB = llvm::BasicBlock::Create(
      builder.getContext(), "copy", &wrapper);
  auto* failBB = llvm::BasicBlock::Create(
      builder.getContext(), "overflow", &wrapper);
  builder.CreateCondBr(builder.CreateICmpULE(length, capacity), copyBB, failBB);
  builder.SetInsertPoint(failBB);
  builder.CreateCall(error, {length, capacity});
  builder.CreateUnreachable();
  builder.SetInsertPoint(copyBB);
}

void define_capacity_error(llvm::Module& module,
                           const FixedStringRuntimeNames& names) {
  llvm::Function* wrapper = get_or_create_capacity_error(module, names);
  if (!wrapper || !wrapper->empty()) return;
  wrapper->setLinkage(llvm::Function::InternalLinkage);
  auto& context = module.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(context);
  auto* exitTy = llvm::FunctionType::get(
      llvm::Type::getVoidTy(context), {i32Ty}, false);
  auto* exitFn = llvm::cast<llvm::Function>(
      module.getOrInsertFunction("exit", exitTy).getCallee());
  auto* block = llvm::BasicBlock::Create(context, "entry", wrapper);
  llvm::IRBuilder<> builder(block);
  const std::string formatName =
      ".fmt." + names.privatePrefix + ".fixed.capacity";
  auto* format = getOrCreateCString(
      module, context, formatName.c_str(),
      "runtime error: fixed-string capacity exceeded (length=%llu, capacity=%llu)\n");
  builder.CreateCall(getOrCreatePrintf(module, context),
                     {cStringPtr(builder, format), wrapper->getArg(0),
                      wrapper->getArg(1)});
  builder.CreateCall(exitFn, {llvm::ConstantInt::get(i32Ty, 1)});
  builder.CreateUnreachable();
}

void define_print(llvm::Module& module,
                  const FixedStringRuntimeNames& names) {
  llvm::Function* wrapper = declared_function(module, names.print);
  if (!wrapper || !wrapper->empty()) return;
  auto& context = module.getContext();
  auto* block = llvm::BasicBlock::Create(context, "entry", wrapper);
  llvm::IRBuilder<> builder(block);
  const std::string formatName =
      ".fmt." + names.privatePrefix + ".fixed.noeol";
  auto* format = getOrCreateCString(
      module, context, formatName.c_str(), "%s");
  builder.CreateCall(getOrCreatePrintf(module, context),
                     {cStringPtr(builder, format),
                      fixed_data(builder, wrapper->getArg(0))});
  builder.CreateRetVoid();
}

void define_init_literal(llvm::Module& module,
                         const FixedStringRuntimeNames& names) {
  llvm::Function* wrapper = declared_function(module, names.initLiteral);
  if (!wrapper || !wrapper->empty()) return;
  auto& context = module.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(context);
  auto* i64Ty = llvm::Type::getInt64Ty(context);
  auto* block = llvm::BasicBlock::Create(context, "entry", wrapper);
  llvm::IRBuilder<> builder(block);
  auto* length = wrapper->getArg(3);
  emit_capacity_check(builder, *wrapper, length, wrapper->getArg(1), names);
  builder.CreateCall(getOrCreateMemcpy(module, context),
                     {fixed_data(builder, wrapper->getArg(0)), wrapper->getArg(2),
                      builder.CreateAdd(length, llvm::ConstantInt::get(i64Ty, 1))});
  builder.CreateStore(builder.CreateTrunc(length, i32Ty),
                      fixed_length_address(builder, wrapper->getArg(0)));
  builder.CreateRetVoid();
}

void define_copy(llvm::Module& module,
                 const FixedStringRuntimeNames& names) {
  llvm::Function* wrapper = declared_function(module, names.copy);
  if (!wrapper || !wrapper->empty()) return;
  auto& context = module.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(context);
  auto* i64Ty = llvm::Type::getInt64Ty(context);
  auto* block = llvm::BasicBlock::Create(context, "entry", wrapper);
  llvm::IRBuilder<> builder(block);
  auto* length32 = builder.CreateLoad(
      i32Ty, fixed_length_address(builder, wrapper->getArg(2)));
  auto* length = builder.CreateZExt(length32, i64Ty);
  emit_capacity_check(builder, *wrapper, length, wrapper->getArg(1), names);
  builder.CreateCall(getOrCreateMemcpy(module, context),
                     {fixed_data(builder, wrapper->getArg(0)),
                      fixed_data(builder, wrapper->getArg(2)),
                      builder.CreateAdd(length, llvm::ConstantInt::get(i64Ty, 1))});
  builder.CreateStore(length32,
                      fixed_length_address(builder, wrapper->getArg(0)));
  builder.CreateRetVoid();
}

void define_from_arc(llvm::Module& module,
                     const FixedStringRuntimeNames& names) {
  llvm::Function* wrapper = declared_function(module, names.fromArc);
  if (!wrapper || !wrapper->empty() || names.arcData.empty()
      || names.arcLength.empty())
    return;
  auto& context = module.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(context), 0);
  auto* i32Ty = llvm::Type::getInt32Ty(context);
  auto* i64Ty = llvm::Type::getInt64Ty(context);
  auto* dataTy = llvm::FunctionType::get(i8Ptr, {i8Ptr}, false);
  auto* lengthTy = llvm::FunctionType::get(i64Ty, {i8Ptr}, false);
  auto* dataFn = llvm::cast<llvm::Function>(
      module.getOrInsertFunction(names.arcData, dataTy).getCallee());
  auto* lengthFn = llvm::cast<llvm::Function>(
      module.getOrInsertFunction(names.arcLength, lengthTy).getCallee());
  auto* block = llvm::BasicBlock::Create(context, "entry", wrapper);
  llvm::IRBuilder<> builder(block);
  auto* length = builder.CreateCall(lengthFn, {wrapper->getArg(2)});
  emit_capacity_check(builder, *wrapper, length, wrapper->getArg(1), names);
  auto* source = builder.CreateCall(dataFn, {wrapper->getArg(2)});
  builder.CreateCall(getOrCreateMemcpy(module, context),
                     {fixed_data(builder, wrapper->getArg(0)), source,
                      builder.CreateAdd(length, llvm::ConstantInt::get(i64Ty, 1))});
  builder.CreateStore(builder.CreateTrunc(length, i32Ty),
                      fixed_length_address(builder, wrapper->getArg(0)));
  builder.CreateRetVoid();
}

void define_to_arc(llvm::Module& module,
                   const FixedStringRuntimeNames& names) {
  llvm::Function* wrapper = declared_function(module, names.toArc);
  if (!wrapper || !wrapper->empty() || names.arcFromLiteral.empty()) return;
  auto& context = module.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(context), 0);
  auto* i32Ty = llvm::Type::getInt32Ty(context);
  auto* i64Ty = llvm::Type::getInt64Ty(context);
  auto* fromTy = llvm::FunctionType::get(i8Ptr, {i8Ptr, i64Ty}, false);
  auto* fromFn = llvm::cast<llvm::Function>(
      module.getOrInsertFunction(names.arcFromLiteral, fromTy).getCallee());
  auto* block = llvm::BasicBlock::Create(context, "entry", wrapper);
  llvm::IRBuilder<> builder(block);
  auto* length = builder.CreateZExt(
      builder.CreateLoad(i32Ty,
                         fixed_length_address(builder, wrapper->getArg(0))),
      i64Ty);
  builder.CreateRet(builder.CreateCall(
      fromFn, {fixed_data(builder, wrapper->getArg(0)), length}));
}

void define_accessors(llvm::Module& module,
                      const FixedStringRuntimeNames& names) {
  auto& context = module.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(context), 0);
  auto* i32Ty = llvm::Type::getInt32Ty(context);
  auto* i64Ty = llvm::Type::getInt64Ty(context);
  if (llvm::Function* wrapper = declared_function(module, names.fixedData);
      wrapper && wrapper->empty()) {
    auto* block = llvm::BasicBlock::Create(context, "entry", wrapper);
    llvm::IRBuilder<> builder(block);
    builder.CreateRet(fixed_data(builder, wrapper->getArg(0)));
  }
  if (llvm::Function* wrapper = declared_function(module, names.fixedLength);
      wrapper && wrapper->empty()) {
    auto* block = llvm::BasicBlock::Create(context, "entry", wrapper);
    llvm::IRBuilder<> builder(block);
    builder.CreateRet(builder.CreateZExt(
        builder.CreateLoad(i32Ty,
                           fixed_length_address(builder, wrapper->getArg(0))),
        i64Ty));
  }
  if (llvm::Function* wrapper =
          declared_function(module, names.fixedLengthAddress);
      wrapper && wrapper->empty()) {
    auto* block = llvm::BasicBlock::Create(context, "entry", wrapper);
    llvm::IRBuilder<> builder(block);
    builder.CreateRet(builder.CreatePointerCast(
        fixed_length_address(builder, wrapper->getArg(0)), i8Ptr));
  }
}

void define_view_equal(llvm::Module& module,
                       const FixedStringRuntimeNames& names) {
  llvm::Function* wrapper = declared_function(module, names.viewEqual);
  if (!wrapper || !wrapper->empty()) return;
  auto& context = module.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(context), 0);
  auto* i32Ty = llvm::Type::getInt32Ty(context);
  auto* i64Ty = llvm::Type::getInt64Ty(context);
  auto* memcmpFn = getOrCreateStrFn(
      module, context, "memcmp", i32Ty, {i8Ptr, i8Ptr, i64Ty});
  auto* entry = llvm::BasicBlock::Create(context, "entry", wrapper);
  auto* compare = llvm::BasicBlock::Create(context, "compare", wrapper);
  auto* mismatch = llvm::BasicBlock::Create(context, "mismatch", wrapper);
  llvm::IRBuilder<> builder(entry);
  builder.CreateCondBr(
      builder.CreateICmpEQ(wrapper->getArg(1), wrapper->getArg(3)), compare,
      mismatch);
  builder.SetInsertPoint(compare);
  auto* compared = builder.CreateCall(
      memcmpFn, {wrapper->getArg(0), wrapper->getArg(2), wrapper->getArg(1)});
  builder.CreateRet(builder.CreateZExt(
      builder.CreateICmpEQ(compared, llvm::ConstantInt::get(i32Ty, 0)), i64Ty));
  builder.SetInsertPoint(mismatch);
  builder.CreateRet(llvm::ConstantInt::get(i64Ty, 0));
}

void define_view_concat(llvm::Module& module,
                        const FixedStringRuntimeNames& names) {
  llvm::Function* wrapper = declared_function(module, names.viewConcat);
  if (!wrapper || !wrapper->empty() || names.arcFromLiteral.empty()) return;
  auto& context = module.getContext();
  auto* i8Ty = llvm::Type::getInt8Ty(context);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(context);
  auto* fromTy = llvm::FunctionType::get(i8Ptr, {i8Ptr, i64Ty}, false);
  auto* fromFn = llvm::cast<llvm::Function>(
      module.getOrInsertFunction(names.arcFromLiteral, fromTy).getCallee());
  auto* block = llvm::BasicBlock::Create(context, "entry", wrapper);
  llvm::IRBuilder<> builder(block);
  auto* length = builder.CreateAdd(wrapper->getArg(1), wrapper->getArg(3));
  auto* bytes = builder.CreateAdd(length, llvm::ConstantInt::get(i64Ty, 1));
  auto* buffer = builder.CreateCall(getOrCreateMalloc(module, context), {bytes});
  builder.CreateCall(getOrCreateMemcpy(module, context),
                     {buffer, wrapper->getArg(0), wrapper->getArg(1)});
  builder.CreateCall(getOrCreateMemcpy(module, context),
                     {builder.CreateGEP(i8Ty, buffer, wrapper->getArg(1)),
                      wrapper->getArg(2), wrapper->getArg(3)});
  builder.CreateStore(llvm::ConstantInt::get(i8Ty, 0),
                      builder.CreateGEP(i8Ty, buffer, length));
  auto* result = builder.CreateCall(fromFn, {buffer, length});
  builder.CreateCall(getOrCreateFree(module, context), {buffer});
  builder.CreateRet(result);
}

void define_view_copy(llvm::Module& module,
                      const FixedStringRuntimeNames& names) {
  llvm::Function* wrapper = declared_function(module, names.viewCopy);
  if (!wrapper || !wrapper->empty() || names.arcFromLiteral.empty()) return;
  auto& context = module.getContext();
  auto* i8Ty = llvm::Type::getInt8Ty(context);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(context);
  auto* fromTy = llvm::FunctionType::get(i8Ptr, {i8Ptr, i64Ty}, false);
  auto* fromFn = llvm::cast<llvm::Function>(
      module.getOrInsertFunction(names.arcFromLiteral, fromTy).getCallee());
  auto* block = llvm::BasicBlock::Create(context, "entry", wrapper);
  llvm::IRBuilder<> builder(block);
  auto* zero = llvm::ConstantInt::get(i64Ty, 0);
  auto* one = llvm::ConstantInt::get(i64Ty, 1);
  auto* rawStart = builder.CreateSelect(
      builder.CreateICmpSLE(wrapper->getArg(2), one), zero,
      builder.CreateSub(wrapper->getArg(2), one));
  auto* start = builder.CreateSelect(
      builder.CreateICmpUGT(rawStart, wrapper->getArg(1)), wrapper->getArg(1),
      rawStart);
  auto* available = builder.CreateSub(wrapper->getArg(1), start);
  auto* positiveCount = builder.CreateSelect(
      builder.CreateICmpSGT(wrapper->getArg(3), zero), wrapper->getArg(3), zero);
  auto* take = builder.CreateSelect(
      builder.CreateICmpUGT(positiveCount, available), available,
      positiveCount);
  builder.CreateRet(builder.CreateCall(
      fromFn, {builder.CreateGEP(i8Ty, wrapper->getArg(0), start), take}));
}

void define_view_pos(llvm::Module& module,
                     const FixedStringRuntimeNames& names) {
  llvm::Function* wrapper = declared_function(module, names.viewPos);
  if (!wrapper || !wrapper->empty()) return;
  auto& context = module.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(context), 0);
  auto* i64Ty = llvm::Type::getInt64Ty(context);
  auto* strstrTy = llvm::FunctionType::get(i8Ptr, {i8Ptr, i8Ptr}, false);
  auto* strstrFn = llvm::cast<llvm::Function>(
      module.getOrInsertFunction("strstr", strstrTy).getCallee());
  auto* entry = llvm::BasicBlock::Create(context, "entry", wrapper);
  auto* found = llvm::BasicBlock::Create(context, "found", wrapper);
  auto* missing = llvm::BasicBlock::Create(context, "missing", wrapper);
  llvm::IRBuilder<> builder(entry);
  auto* result = builder.CreateCall(
      strstrFn, {wrapper->getArg(2), wrapper->getArg(0)});
  builder.CreateCondBr(
      builder.CreateICmpNE(result, llvm::ConstantPointerNull::get(i8Ptr)), found,
      missing);
  builder.SetInsertPoint(found);
  builder.CreateRet(builder.CreateAdd(
      builder.CreateSub(builder.CreatePtrToInt(result, i64Ty),
                        builder.CreatePtrToInt(wrapper->getArg(2), i64Ty)),
      llvm::ConstantInt::get(i64Ty, 1)));
  builder.SetInsertPoint(missing);
  builder.CreateRet(llvm::ConstantInt::get(i64Ty, 0));
}

void define_insert(llvm::Module& module,
                   const FixedStringRuntimeNames& names) {
  llvm::Function* wrapper = declared_function(module, names.fixedInsert);
  if (!wrapper || !wrapper->empty()) return;
  auto& context = module.getContext();
  auto* i8Ty = llvm::Type::getInt8Ty(context);
  auto* i32Ty = llvm::Type::getInt32Ty(context);
  auto* i64Ty = llvm::Type::getInt64Ty(context);
  auto* block = llvm::BasicBlock::Create(context, "entry", wrapper);
  llvm::IRBuilder<> builder(block);
  auto* oldLength = builder.CreateZExt(
      builder.CreateLoad(i32Ty, wrapper->getArg(1)), i64Ty);
  auto* newLength = builder.CreateAdd(oldLength, wrapper->getArg(4));
  emit_capacity_check(builder, *wrapper, newLength, wrapper->getArg(2), names);
  auto* one = llvm::ConstantInt::get(i64Ty, 1);
  auto* lowerPos = builder.CreateSelect(
      builder.CreateICmpSLT(wrapper->getArg(5), one), one, wrapper->getArg(5));
  auto* endPos = builder.CreateAdd(oldLength, one);
  auto* position = builder.CreateSelect(
      builder.CreateICmpUGT(lowerPos, endPos), endPos, lowerPos);
  auto* offset = builder.CreateSub(position, one);
  auto* sourceCopy = builder.CreateCall(
      getOrCreateMalloc(module, context),
      {builder.CreateSelect(
          builder.CreateICmpEQ(wrapper->getArg(4),
                               llvm::ConstantInt::get(i64Ty, 0)),
          one, wrapper->getArg(4))});
  builder.CreateCall(getOrCreateMemcpy(module, context),
                     {sourceCopy, wrapper->getArg(3), wrapper->getArg(4)});
  auto* destination = builder.CreateGEP(i8Ty, wrapper->getArg(0), offset);
  builder.CreateCall(getOrCreateMemmove(module, context),
                     {builder.CreateGEP(i8Ty, destination, wrapper->getArg(4)),
                      destination,
                      builder.CreateAdd(builder.CreateSub(oldLength, offset), one)});
  builder.CreateCall(getOrCreateMemcpy(module, context),
                     {destination, sourceCopy, wrapper->getArg(4)});
  builder.CreateCall(getOrCreateFree(module, context), {sourceCopy});
  builder.CreateStore(builder.CreateTrunc(newLength, i32Ty), wrapper->getArg(1));
  builder.CreateRetVoid();
}

void define_delete(llvm::Module& module,
                   const FixedStringRuntimeNames& names) {
  llvm::Function* wrapper = declared_function(module, names.fixedDelete);
  if (!wrapper || !wrapper->empty()) return;
  auto& context = module.getContext();
  auto* i8Ty = llvm::Type::getInt8Ty(context);
  auto* i32Ty = llvm::Type::getInt32Ty(context);
  auto* i64Ty = llvm::Type::getInt64Ty(context);
  auto* entry = llvm::BasicBlock::Create(context, "entry", wrapper);
  auto* mutate = llvm::BasicBlock::Create(context, "mutate", wrapper);
  auto* done = llvm::BasicBlock::Create(context, "done", wrapper);
  llvm::IRBuilder<> builder(entry);
  auto* oldLength = builder.CreateZExt(
      builder.CreateLoad(i32Ty, wrapper->getArg(1)), i64Ty);
  auto* one = llvm::ConstantInt::get(i64Ty, 1);
  auto* validPos = builder.CreateAnd(
      builder.CreateICmpSGE(wrapper->getArg(3), one),
      builder.CreateICmpULE(wrapper->getArg(3), oldLength));
  auto* validCount = builder.CreateICmpSGT(
      wrapper->getArg(4), llvm::ConstantInt::get(i64Ty, 0));
  builder.CreateCondBr(builder.CreateAnd(validPos, validCount), mutate, done);
  builder.SetInsertPoint(mutate);
  auto* offset = builder.CreateSub(wrapper->getArg(3), one);
  auto* available = builder.CreateSub(oldLength, offset);
  auto* removed = builder.CreateSelect(
      builder.CreateICmpUGT(wrapper->getArg(4), available), available,
      wrapper->getArg(4));
  auto* newLength = builder.CreateSub(oldLength, removed);
  auto* destination = builder.CreateGEP(i8Ty, wrapper->getArg(0), offset);
  auto* source = builder.CreateGEP(i8Ty, destination, removed);
  builder.CreateCall(getOrCreateMemmove(module, context),
                     {destination, source,
                      builder.CreateAdd(builder.CreateSub(oldLength,
                                                          builder.CreateAdd(offset, removed)),
                                        one)});
  builder.CreateStore(builder.CreateTrunc(newLength, i32Ty), wrapper->getArg(1));
  builder.CreateBr(done);
  builder.SetInsertPoint(done);
  builder.CreateRetVoid();
}

} // namespace

void materializeFixedStringRuntime(llvm::Module& module,
                                   const FixedStringRuntimeNames& names) {
  define_print(module, names);
  define_init_literal(module, names);
  define_copy(module, names);
  define_from_arc(module, names);
  define_to_arc(module, names);
  define_accessors(module, names);
  define_view_equal(module, names);
  define_view_concat(module, names);
  define_view_copy(module, names);
  define_view_pos(module, names);
  define_insert(module, names);
  define_delete(module, names);
  define_capacity_error(module, names);
}

} // namespace bucle::runtime
