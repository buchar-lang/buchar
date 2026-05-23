// =============================================
// File: src\compiler\backend\runtime\llvm_runtime.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/backend/runtime/llvm_runtime.hpp>

#include <llvm/IR/Constants.h>
#include <llvm/IR/DerivedTypes.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/GlobalVariable.h>
#include <llvm/IR/IRBuilder.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Type.h>

namespace bucle::runtime {
namespace {

static llvm::Function* getOrCreatePrintf(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* F = M.getFunction("printf")) return F;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i8Ty = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* FT = llvm::FunctionType::get(i32Ty, {i8Ptr}, true);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, "printf", &M);
}

static llvm::Function* getOrCreateScanf(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* F = M.getFunction("scanf")) return F;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* FT = llvm::FunctionType::get(i32Ty, {i8Ptr}, true);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, "scanf", &M);
}

static llvm::GlobalVariable* getOrCreateCString(llvm::Module& M,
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

static llvm::Value* cStringPtr(llvm::IRBuilder<>& B, llvm::GlobalVariable* G) {
  auto& C = B.getContext();
  auto* zero32 = llvm::ConstantInt::get(llvm::Type::getInt32Ty(C), 0);
  return B.CreateInBoundsGEP(G->getValueType(), G, {zero32, zero32});
}

// PascalString struct type: { i64 len, i64 cap, ptr data }
// Declared early because write_cstr and other helpers use it.
static llvm::StructType* getPascalStringStructTy(llvm::LLVMContext& C) {
  if (auto* ty = llvm::StructType::getTypeByName(C, "PascalString")) return ty;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return llvm::StructType::create(C, {i64Ty, i64Ty, ptrTy}, "PascalString");
}

static void defineWriteI64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("write_i64");
  if (!W || !W->empty()) return;

  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);

  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.i64", "%lld");
  llvm::Value* x = W->getArg(0);
  B.CreateCall(printfF, {cStringPtr(B, fmtG), x});
  B.CreateRetVoid();
}

static void defineWriteF64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("write_f64");
  if (!W || !W->empty()) return;

  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);

  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.f64", "%g");
  llvm::Value* x = W->getArg(0);
  B.CreateCall(printfF, {cStringPtr(B, fmtG), x});
  B.CreateRetVoid();
}

static void defineWriteCStrBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("write_cstr");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* strTy = getPascalStringStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG    = getOrCreateCString(M, C, ".fmt.cstr", "%s");
  // Load data field from PascalString struct.
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 2), "data");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), data});
  B.CreateRetVoid();
}

static void defineWriteBoolBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("write_bool");
  if (!W || !W->empty()) return;

  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);

  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.bool", "%s");
  auto* trueG = getOrCreateCString(M, C, ".str.true", "true");
  auto* falseG = getOrCreateCString(M, C, ".str.false", "false");

  llvm::Value* cond = W->getArg(0);
  llvm::Value* truePtr = cStringPtr(B, trueG);
  llvm::Value* falsePtr = cStringPtr(B, falseG);
  llvm::Value* text = B.CreateSelect(cond, truePtr, falsePtr);
  B.CreateCall(printfF, {cStringPtr(B, fmtG), text});
  B.CreateRetVoid();
}

static void defineWriteCharI64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("write_char_i64");
  if (!W || !W->empty()) return;

  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);

  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.char", "%c");
  // Argument is i64; truncate to i32 for printf %c.
  llvm::Value* x = W->getArg(0);
  llvm::Value* x32 = B.CreateTrunc(x, llvm::Type::getInt32Ty(C));
  B.CreateCall(printfF, {cStringPtr(B, fmtG), x32});
  B.CreateRetVoid();
}

static void defineReadLineBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("read_line");
  if (!W || !W->empty()) return;

  auto& C = M.getContext();
  auto* i8Ty = llvm::Type::getInt8Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);

  // Static 256-byte buffer (fine for an academic VM).
  auto* bufTy = llvm::ArrayType::get(i8Ty, 256);
  auto* bufG  = new llvm::GlobalVariable(
    M, bufTy, false, llvm::GlobalValue::PrivateLinkage,
    llvm::ConstantAggregateZero::get(bufTy), "_read_line_buf");
  bufG->setAlignment(llvm::MaybeAlign(1));

  // Use scanf instead of fgets to avoid the Windows CRT stdin symbol issue.
  // "%255[^\n]" reads up to 255 non-newline characters (newline not stored).
  // "%*c"       consumes the trailing newline without storing it.
  // For an empty line the first scanf returns 0 and buf stays as ""; the
  // second still drains the newline so the next read starts fresh.
  auto* scanfF = getOrCreateScanf(M, C);

  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);

  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  llvm::Value* bufPtr = B.CreateInBoundsGEP(bufTy, bufG, {zero32, zero32});

  auto* rdFmtG   = getOrCreateCString(M, C, ".fmt.rd.str",  "%255[^\n]");
  auto* skipFmtG = getOrCreateCString(M, C, ".fmt.skip.nl", "%*c");
  B.CreateCall(scanfF, {cStringPtr(B, rdFmtG), bufPtr});
  B.CreateCall(scanfF, {cStringPtr(B, skipFmtG)});
  B.CreateRet(bufPtr);
}

static void defineReadI64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("read_i64");
  if (!W || !W->empty()) return;

  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);

  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);

  auto* slot   = B.CreateAlloca(i64Ty, nullptr, "val");
  auto* fmtG   = getOrCreateCString(M, C, ".fmt.rd.i64", "%lld");
  auto* scanfF = getOrCreateScanf(M, C);
  B.CreateCall(scanfF, {cStringPtr(B, fmtG), slot});
  auto* result = B.CreateLoad(i64Ty, slot);
  B.CreateRet(result);
}

static void defineReadF64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("read_f64");
  if (!W || !W->empty()) return;

  auto& C = M.getContext();
  auto* f64Ty = llvm::Type::getDoubleTy(C);

  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);

  auto* slot   = B.CreateAlloca(f64Ty, nullptr, "val");
  auto* fmtG   = getOrCreateCString(M, C, ".fmt.rd.f64", "%lf");
  auto* scanfF = getOrCreateScanf(M, C);
  B.CreateCall(scanfF, {cStringPtr(B, fmtG), slot});
  auto* result = B.CreateLoad(f64Ty, slot);
  B.CreateRet(result);
}

// Helper: declare a (f64)->f64 C math function if not yet present.
static llvm::Function* getOrCreateF64Fn(llvm::Module& M, llvm::LLVMContext& C,
                                        const char* name) {
  if (auto* F = M.getFunction(name)) return F;
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* FT = llvm::FunctionType::get(f64Ty, {f64Ty}, false);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, name, &M);
}

static void definePascalAbsI64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_abs_i64");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* x    = W->getArg(0);
  auto* negX = B.CreateNeg(x);
  auto* isNeg = B.CreateICmpSLT(x, llvm::ConstantInt::get(i64Ty, 0));
  B.CreateRet(B.CreateSelect(isNeg, negX, x));
}

static void definePascalAbsF64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_abs_f64");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  // fabs via inline select: x < 0.0 ? -x : x
  auto* x    = W->getArg(0);
  auto* negX = B.CreateFNeg(x);
  auto* isNeg = B.CreateFCmpOLT(x, llvm::ConstantFP::get(f64Ty, 0.0));
  B.CreateRet(B.CreateSelect(isNeg, negX, x));
}

static void definePascalSqrtBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_sqrt");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  // Delegate to C library sqrt(double)
  auto* sqrtF = getOrCreateF64Fn(M, C, "sqrt");
  B.CreateRet(B.CreateCall(sqrtF, {W->getArg(0)}));
}

static void definePascalTruncBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_trunc");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  // C library trunc(double) -> double, then fptosi
  auto* truncF = getOrCreateF64Fn(M, C, "trunc");
  auto* truncated = B.CreateCall(truncF, {W->getArg(0)});
  B.CreateRet(B.CreateFPToSI(truncated, i64Ty));
}

static void definePascalRoundBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_round");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  // C library round(double) -> double (half-away-from-zero), then fptosi
  auto* roundF = getOrCreateF64Fn(M, C, "round");
  auto* rounded = B.CreateCall(roundF, {W->getArg(0)});
  B.CreateRet(B.CreateFPToSI(rounded, i64Ty));
}

// Helper: declare an external C function with the given signature.
static llvm::Function* getOrCreateStrFn(llvm::Module& M, llvm::LLVMContext& C,
                                        const char* name,
                                        llvm::Type* retTy,
                                        std::initializer_list<llvm::Type*> params) {
  if (auto* F = M.getFunction(name)) return F;
  auto* FT = llvm::FunctionType::get(retTy, llvm::ArrayRef<llvm::Type*>(params), false);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, name, &M);
}

static llvm::Function* getOrCreateMalloc(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "malloc", ptrTy, {llvm::Type::getInt64Ty(C)});
}

static llvm::Function* getOrCreateFree(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "free", llvm::Type::getVoidTy(C), {ptrTy});
}

static llvm::Function* getOrCreateMemcpy(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "memcpy", ptrTy, {ptrTy, ptrTy, llvm::Type::getInt64Ty(C)});
}

static llvm::Function* getOrCreateMemmove(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "memmove", ptrTy, {ptrTy, ptrTy, llvm::Type::getInt64Ty(C)});
}

static llvm::Function* getOrCreateRealloc(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "realloc", ptrTy, {ptrTy, llvm::Type::getInt64Ty(C)});
}

// Helper: declare pascal_string_alloc(i64) -> ptr for internal call sites.
static llvm::Function* getOrCreatePascalStringAlloc(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "pascal_string_alloc", ptrTy, {llvm::Type::getInt64Ty(C)});
}

// ARC function helpers — used by string runtime functions under L1b.
static llvm::Function* getOrCreateBucleArcAlloc(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "bucle_arc_alloc", ptrTy, {llvm::Type::getInt32Ty(C)});
}

static llvm::Function* getOrCreateBucleArcRetain(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "bucle_arc_retain", ptrTy, {ptrTy});
}

static llvm::Function* getOrCreateBucleArcRelease(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "bucle_arc_release", llvm::Type::getVoidTy(C), {ptrTy});
}

static llvm::Function* getOrCreateBucleArcRegisterType(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "bucle_arc_register_type", llvm::Type::getInt32Ty(C), {ptrTy});
}

// Global holding the registered string type_id; set by pascal_strings_init().
static llvm::GlobalVariable* getOrCreatePascalStringTypeId(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kPascalStringTypeId")) return G;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  return new llvm::GlobalVariable(M, i32Ty, false, llvm::GlobalValue::InternalLinkage,
                                  llvm::ConstantInt::get(i32Ty, 0), "kPascalStringTypeId");
}

// Forward declaration — defined in the ARC B0 section below.
static llvm::StructType* getBucleArcTypeDescStructTy(llvm::LLVMContext& C);

// Global BucleArcTypeDesc for the PascalString type.
// Created lazily by definePascalStringsInitBodyIfNeeded.
static llvm::GlobalVariable* getOrCreatePascalStringDesc(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kPascalStringDesc")) return G;
  auto* ptrTy  = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* descTy = getBucleArcTypeDescStructTy(C);
  auto* null   = llvm::ConstantPointerNull::get(ptrTy);
  // typeName: pointer to "string" C string constant.
  auto* typeNameG = getOrCreateCString(M, C, ".str.pascal_typename", "string");
  // destructor: declared here, body filled by definePascalStringArcDestructorBodyIfNeeded.
  auto* dtorFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy}, false);
  auto* dtorF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("pascal_string_arc_destructor", dtorFT).getCallee());
  auto* descVal = llvm::ConstantStruct::get(descTy,
      {typeNameG,                             // typeName (ptr to "string\0")
       llvm::ConstantInt::get(i64Ty, 24),     // payloadSize = sizeof(PascalString)
       dtorF,                                  // destructor
       null, null, null});                     // copy, trace, repr: not implemented
  return new llvm::GlobalVariable(M, descTy, /*isConstant=*/true,
                                  llvm::GlobalValue::InternalLinkage,
                                  descVal, "kPascalStringDesc");
}

// pascal_string_alloc(i64 cap) -> ptr
// Allocates an ARC-managed PascalString payload + data buffer of cap+1 bytes; len=0.
// Calls pascal_strings_init() lazily so programs that omit explicit startup wiring
// still work correctly (init is idempotent — registers only once).
// Declared lazily by callers (from_literal, concat, copy) via getOrCreatePascalStringAlloc.
static void definePascalStringAllocBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_alloc");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty    = llvm::Type::getInt8Ty(C);
  auto* i32Ty   = llvm::Type::getInt32Ty(C);
  auto* i64Ty   = llvm::Type::getInt64Ty(C);
  auto* strTy   = getPascalStringStructTy(C);
  auto* mallocF = getOrCreateMalloc(M, C);
  auto* allocF  = getOrCreateBucleArcAlloc(M, C);
  auto* tidG    = getOrCreatePascalStringTypeId(M, C);
  // Declare pascal_strings_init() so the lazy-init call can be emitted.
  auto* initFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {}, false);
  auto* initF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("pascal_strings_init", initFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  // Lazy init: ensures the string type is registered before the first allocation.
  B.CreateCall(initF, {});
  // Allocate ARC-managed struct via bucle_arc_alloc(kPascalStringTypeId).
  // Returns a pointer to the 24-byte PascalString payload (header is 16 bytes before it).
  auto* tid = B.CreateLoad(i32Ty, tidG, "tid");
  auto* s   = B.CreateCall(allocF, {tid}, "s");
  B.CreateStore(llvm::ConstantInt::get(i64Ty, 0), B.CreateStructGEP(strTy, s, 0));
  B.CreateStore(W->getArg(0),                      B.CreateStructGEP(strTy, s, 1));
  auto* dataSz = B.CreateAdd(W->getArg(0), llvm::ConstantInt::get(i64Ty, 1), "dsz");
  auto* data   = B.CreateCall(mallocF, {dataSz}, "data");
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0), data);
  B.CreateStore(data, B.CreateStructGEP(strTy, s, 2));
  B.CreateRet(s);
}

// pascal_string_free(ptr s) -> void
// Delegates to bucle_arc_release; ARC calls the destructor (which frees data) then
// frees the header+struct block. Null-safety is inside bucle_arc_release.
static void definePascalStringFreeBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_free");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* releaseF = getOrCreateBucleArcRelease(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateCall(releaseF, {W->getArg(0)});
  B.CreateRetVoid();
}

// pascal_string_from_literal(ptr cstr, i64 len) -> ptr
// Wraps a compile-time C string in a fresh heap PascalString.
static void definePascalStringFromLiteralBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_from_literal");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strTy = getPascalStringStructTy(C);
  auto* allocF  = getOrCreatePascalStringAlloc(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* len  = W->getArg(1);
  auto* s    = B.CreateCall(allocF, {len}, "s");
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, s, 2), "data");
  B.CreateCall(memcpyF, {data, W->getArg(0), len});
  auto* term = B.CreateGEP(i8Ty, data, {len}, "term");
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0), term);
  B.CreateStore(len, B.CreateStructGEP(strTy, s, 0));
  B.CreateRet(s);
}

// pascal_string_length(ptr s) -> i64
static void definePascalStringLengthBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_length");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strTy = getPascalStringStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, W->getArg(0), 0)));
}

// pascal_string_concat(ptr a, ptr b) -> ptr
static void definePascalStringConcatBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_concat");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty    = llvm::Type::getInt8Ty(C);
  auto* i8Ptr   = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty   = llvm::Type::getInt64Ty(C);
  auto* strTy   = getPascalStringStructTy(C);
  auto* allocF  = getOrCreatePascalStringAlloc(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* a = W->getArg(0);
  auto* b = W->getArg(1);
  auto* aLen   = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, a, 0), "alen");
  auto* bLen   = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, b, 0), "blen");
  auto* newLen = B.CreateAdd(aLen, bLen, "newlen");
  auto* r      = B.CreateCall(allocF, {newLen}, "r");
  auto* rData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, r, 2), "rdata");
  auto* aData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, a, 2), "adata");
  B.CreateCall(memcpyF, {rData, aData, aLen});
  auto* rData2 = B.CreateGEP(i8Ty, rData, {aLen}, "rdata2");
  auto* bData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, b, 2), "bdata");
  B.CreateCall(memcpyF, {rData2, bData, bLen});
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0),
                B.CreateGEP(i8Ty, rData, {newLen}, "term"));
  B.CreateStore(newLen, B.CreateStructGEP(strTy, r, 0));
  B.CreateRet(r);
}

// pascal_string_copy(ptr s, i64 from, i64 count) -> ptr
// Pascal Copy: from is 1-based; count is clamped to available chars.
// Declared lazily by pascal_string_copy_heap via getOrInsertFunction.
static void definePascalStringCopyBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_copy");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty   = llvm::Type::getInt8Ty(C);
  auto* i8Ptr  = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* strTy   = getPascalStringStructTy(C);
  auto* allocF  = getOrCreatePascalStringAlloc(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* s      = W->getArg(0);
  auto* from   = W->getArg(1);
  auto* count  = W->getArg(2);
  auto* srcLen = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, s, 0), "srclen");
  auto* start  = B.CreateSub(from, llvm::ConstantInt::get(i64Ty, 1), "start");
  auto* avail  = B.CreateSub(srcLen, start, "avail");
  // actual = min(count, avail); clamp to 0 below
  auto* useCount = B.CreateICmpSLE(count, avail, "usecount");
  auto* actual   = B.CreateSelect(useCount, count, avail, "actual");
  auto* pos      = B.CreateICmpSLT(actual, llvm::ConstantInt::get(i64Ty, 0), "neg");
  auto* safe     = B.CreateSelect(pos, llvm::ConstantInt::get(i64Ty, 0), actual, "safe");
  auto* r      = B.CreateCall(allocF, {safe}, "r");
  auto* sData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, s, 2), "sdata");
  auto* src    = B.CreateGEP(i8Ty, sData, {start}, "src");
  auto* rData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, r, 2), "rdata");
  B.CreateCall(memcpyF, {rData, src, safe});
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0),
                B.CreateGEP(i8Ty, rData, {safe}, "term"));
  B.CreateStore(safe, B.CreateStructGEP(strTy, r, 0));
  B.CreateRet(r);
}

// pascal_string_copy_heap(ptr s) -> ptr
// ARC: retain the existing PascalString instead of making a deep copy.
// Both the caller's variable and the new slot will share the same backing buffer.
static void definePascalStringCopyHeapBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_copy_heap");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* retainF = getOrCreateBucleArcRetain(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateCall(retainF, {W->getArg(0)}));
}

// pascal_string_pos(ptr sub, ptr s) -> i64
// Pascal Pos: finds sub in s; returns 1-based index or 0.
static void definePascalStringPosBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_pos");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strTy = getPascalStringStructTy(C);
  auto* strstrF = getOrCreateStrFn(M, C, "strstr", i8Ptr, {i8Ptr, i8Ptr});
  auto* null    = llvm::ConstantPointerNull::get(i8Ptr);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* foundBB = llvm::BasicBlock::Create(C, "found", W);
  auto* missBB  = llvm::BasicBlock::Create(C, "miss", W);
  llvm::IRBuilder<> B(entryBB);
  auto* subData = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 2));
  auto* sData   = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(1), 2));
  auto* hit     = B.CreateCall(strstrF, {sData, subData}, "hit");
  B.CreateCondBr(B.CreateICmpEQ(hit, null), missBB, foundBB);
  B.SetInsertPoint(foundBB);
  auto* hitInt  = B.CreatePtrToInt(hit,   i64Ty);
  auto* baseInt = B.CreatePtrToInt(sData, i64Ty);
  B.CreateRet(B.CreateAdd(B.CreateSub(hitInt, baseInt),
                           llvm::ConstantInt::get(i64Ty, 1)));
  B.SetInsertPoint(missBB);
  B.CreateRet(llvm::ConstantInt::get(i64Ty, 0));
}

// pascal_string_eq(ptr a, ptr b) -> i64
// Returns 1 if strings have equal content, 0 otherwise.
static void definePascalStringEqBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_eq");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strTy = getPascalStringStructTy(C);
  auto* memcmpF = getOrCreateStrFn(M, C, "memcmp", i32Ty, {i8Ptr, i8Ptr, i64Ty});
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* cmpBB   = llvm::BasicBlock::Create(C, "cmp",   W);
  auto* retTBB  = llvm::BasicBlock::Create(C, "ret1",  W);
  auto* retFBB  = llvm::BasicBlock::Create(C, "ret0",  W);
  llvm::IRBuilder<> B(entryBB);
  auto* aLen = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, W->getArg(0), 0), "alen");
  auto* bLen = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, W->getArg(1), 0), "blen");
  B.CreateCondBr(B.CreateICmpEQ(aLen, bLen), cmpBB, retFBB);
  B.SetInsertPoint(cmpBB);
  auto* aData = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 2));
  auto* bData = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(1), 2));
  auto* cmp   = B.CreateCall(memcmpF, {aData, bData, aLen});
  B.CreateCondBr(B.CreateICmpEQ(cmp, llvm::ConstantInt::get(i32Ty, 0)), retTBB, retFBB);
  B.SetInsertPoint(retTBB);
  B.CreateRet(llvm::ConstantInt::get(i64Ty, 1));
  B.SetInsertPoint(retFBB);
  B.CreateRet(llvm::ConstantInt::get(i64Ty, 0));
}

// pascal_string_insert(ptr sub, ptr s, i64 pos) -> void
// In-place insert: inserts sub->data into s at pos (1-based); reallocates if needed.
static void definePascalStringInsertBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_insert");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty     = llvm::Type::getInt8Ty(C);
  auto* i8Ptr    = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty    = llvm::Type::getInt64Ty(C);
  auto* strTy    = getPascalStringStructTy(C);
  auto* memcpyF  = getOrCreateMemcpy(M, C);
  auto* memmoveF = getOrCreateMemmove(M, C);
  auto* reallocF = getOrCreateRealloc(M, C);
  auto* i64z     = llvm::ConstantInt::get(i64Ty, 0);
  auto* entryBB  = llvm::BasicBlock::Create(C, "entry",     W);
  auto* doBB     = llvm::BasicBlock::Create(C, "do_insert", W);
  auto* exitBB   = llvm::BasicBlock::Create(C, "exit",      W);
  llvm::IRBuilder<> B(entryBB);
  auto* sub    = W->getArg(0);
  auto* s      = W->getArg(1);
  auto* pos    = W->getArg(2);
  auto* subLen = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, sub, 0), "sublen");
  B.CreateCondBr(B.CreateICmpEQ(subLen, i64z), exitBB, doBB);
  B.SetInsertPoint(doBB);
  auto* sLen   = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, s, 0), "slen");
  auto* sCap   = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, s, 1), "scap");
  auto* newLen = B.CreateAdd(sLen, subLen, "newlen");
  // clamp insertAt = pos-1 to [0, sLen]
  auto* at0  = B.CreateSub(pos, llvm::ConstantInt::get(i64Ty, 1));
  auto* at1  = B.CreateSelect(B.CreateICmpSLT(at0, i64z), i64z, at0);
  auto* at   = B.CreateSelect(B.CreateICmpSGT(at1, sLen), sLen, at1, "at");
  // realloc data if newLen >= sCap
  auto* sDataP   = B.CreateStructGEP(strTy, s, 2, "sdatap");
  auto* sData    = B.CreateLoad(i8Ptr, sDataP, "sdata");
  auto* needReal = B.CreateICmpSGE(newLen, sCap);
  auto* newCap   = B.CreateAdd(newLen, llvm::ConstantInt::get(i64Ty, 16));
  auto* rData    = B.CreateCall(reallocF, {sData, newCap}, "rdata");
  auto* fData    = B.CreateSelect(needReal, rData, sData, "fdata");
  B.CreateStore(fData, sDataP);
  B.CreateStore(B.CreateSelect(needReal, newCap, sCap), B.CreateStructGEP(strTy, s, 1));
  // memmove(fData + at + subLen, fData + at, sLen - at)
  auto* tail   = B.CreateSub(sLen, at, "tail");
  auto* movDst = B.CreateGEP(i8Ty, fData, {B.CreateAdd(at, subLen)});
  auto* movSrc = B.CreateGEP(i8Ty, fData, {at});
  B.CreateCall(memmoveF, {movDst, movSrc, tail});
  // memcpy(fData + at, sub->data, subLen)
  auto* subData = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, sub, 2), "subdata");
  B.CreateCall(memcpyF, {B.CreateGEP(i8Ty, fData, {at}), subData, subLen});
  // null-terminate; update len
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0), B.CreateGEP(i8Ty, fData, {newLen}));
  B.CreateStore(newLen, B.CreateStructGEP(strTy, s, 0));
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
}

// pascal_string_delete(ptr s, i64 pos, i64 count) -> void
// In-place delete: removes count chars from s starting at pos (1-based).
static void definePascalStringDeleteBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_delete");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty     = llvm::Type::getInt8Ty(C);
  auto* i8Ptr    = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty    = llvm::Type::getInt64Ty(C);
  auto* strTy    = getPascalStringStructTy(C);
  auto* memmoveF = getOrCreateMemmove(M, C);
  auto* i64z     = llvm::ConstantInt::get(i64Ty, 0);
  auto* entryBB  = llvm::BasicBlock::Create(C, "entry",  W);
  auto* doBB     = llvm::BasicBlock::Create(C, "do_del", W);
  auto* exitBB   = llvm::BasicBlock::Create(C, "exit",   W);
  llvm::IRBuilder<> B(entryBB);
  auto* s     = W->getArg(0);
  auto* pos   = W->getArg(1);
  auto* count = W->getArg(2);
  auto* sLen  = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, s, 0), "slen");
  auto* at0   = B.CreateSub(pos, llvm::ConstantInt::get(i64Ty, 1), "at0");
  auto* skip  = B.CreateOr(B.CreateICmpSGE(at0, sLen),
                            B.CreateICmpSLE(count, i64z), "skip");
  B.CreateCondBr(skip, exitBB, doBB);
  B.SetInsertPoint(doBB);
  auto* avail  = B.CreateSub(sLen, at0, "avail");
  auto* actual = B.CreateSelect(B.CreateICmpSLE(count, avail), count, avail, "actual");
  auto* sData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, s, 2), "sdata");
  auto* dst    = B.CreateGEP(i8Ty, sData, {at0});
  auto* src    = B.CreateGEP(i8Ty, sData, {B.CreateAdd(at0, actual)});
  auto* tail   = B.CreateSub(avail, actual, "tail");
  B.CreateCall(memmoveF, {dst, src, tail});
  auto* newLen = B.CreateSub(sLen, actual, "newlen");
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0), B.CreateGEP(i8Ty, sData, {newLen}));
  B.CreateStore(newLen, B.CreateStructGEP(strTy, s, 0));
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
}

static void definePascalOrdBoolBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_ord_bool");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateZExt(W->getArg(0), i64Ty));
}

static void defineWriteNewlineBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("write_newline");
  if (!W || !W->empty()) return;

  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);

  auto* printfF = getOrCreatePrintf(M, C);
  auto* nlG = getOrCreateCString(M, C, ".str.nl", "\n");
  B.CreateCall(printfF, {cStringPtr(B, nlG)});
  B.CreateRetVoid();
}

static void definePascalSetFillRangeBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_set_fill_range");
  if (!W || !W->empty()) return;
  auto& Ctx  = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(Ctx);
  // words(ptr), lo(i64), hi(i64), base_low(i64)
  auto* words    = W->getArg(0);
  auto* lo       = W->getArg(1);
  auto* hi       = W->getArg(2);
  auto* base_low = W->getArg(3);

  auto* entryBB  = llvm::BasicBlock::Create(Ctx, "entry",       W);
  auto* headerBB = llvm::BasicBlock::Create(Ctx, "loop.header", W);
  auto* bodyBB   = llvm::BasicBlock::Create(Ctx, "loop.body",   W);
  auto* exitBB   = llvm::BasicBlock::Create(Ctx, "exit",        W);

  llvm::IRBuilder<> B(entryBB);
  B.CreateBr(headerBB);

  B.SetInsertPoint(headerBB);
  auto* phi = B.CreatePHI(i64Ty, 2, "i");
  phi->addIncoming(lo, entryBB);
  B.CreateCondBr(B.CreateICmpSLE(phi, hi, "cmp"), bodyBB, exitBB);

  B.SetInsertPoint(bodyBB);
  auto* offset  = B.CreateSub(phi, base_low, "offset");
  auto* wordIdx = B.CreateLShr(offset, llvm::ConstantInt::get(i64Ty, 6), "widx");
  auto* bitIdx  = B.CreateAnd(offset, llvm::ConstantInt::get(i64Ty, 63), "bidx");
  auto* mask    = B.CreateShl(llvm::ConstantInt::get(i64Ty, 1), bitIdx, "mask");
  auto* wPtr    = B.CreateGEP(i64Ty, words, {wordIdx}, "wptr");
  auto* word    = B.CreateLoad(i64Ty, wPtr, "word");
  B.CreateStore(B.CreateOr(word, mask, "nword"), wPtr);
  auto* iNext   = B.CreateAdd(phi, llvm::ConstantInt::get(i64Ty, 1), "inext");
  phi->addIncoming(iNext, bodyBB);
  B.CreateBr(headerBB);

  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
}

// ---- String ARC integration (L1b) ----

// pascal_string_arc_destructor(ptr payload) -> void
// Called by bucle_arc_release when the PascalString refcount reaches zero.
// Frees the data buffer; the ARC runtime frees the header+struct block itself.
static void definePascalStringArcDestructorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_arc_destructor");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* strTy = getPascalStringStructTy(C);
  auto* freeF = getOrCreateFree(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 2), "data");
  B.CreateCall(freeF, {data});
  B.CreateRetVoid();
}

// pascal_strings_init() -> void
// Idempotent: registers the PascalString type only if not yet registered
// (kPascalStringTypeId == 0). Safe to call multiple times; also called
// lazily from pascal_string_alloc for programs that skip explicit startup wiring.
static void definePascalStringsInitBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_strings_init");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* regF  = getOrCreateBucleArcRegisterType(M, C);
  auto* descG = getOrCreatePascalStringDesc(M, C);
  auto* tidG  = getOrCreatePascalStringTypeId(M, C);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",   W);
  auto* doRegBB = llvm::BasicBlock::Create(C, "do_reg",  W);
  auto* exitBB  = llvm::BasicBlock::Create(C, "exit",    W);
  llvm::IRBuilder<> B(entryBB);
  auto* tid = B.CreateLoad(i32Ty, tidG, "tid");
  // If type_id != 0 it is already registered — skip.
  B.CreateCondBr(B.CreateICmpNE(tid, llvm::ConstantInt::get(i32Ty, 0)), exitBB, doRegBB);
  B.SetInsertPoint(doRegBB);
  auto* newTid = B.CreateCall(regF, {descG}, "new_tid");
  B.CreateStore(newTid, tidG);
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
}

// ---- ARC runtime (B0) ----

static llvm::StructType* getBucleArcHeaderStructTy(llvm::LLVMContext& C) {
  if (auto* ty = llvm::StructType::getTypeByName(C, "BucleArcHeader")) return ty;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  // { uint64_t refcount, uint32_t type_id, uint32_t flags }
  return llvm::StructType::create(C, {i64Ty, i32Ty, i32Ty}, "BucleArcHeader");
}

static llvm::StructType* getBucleArcTypeDescStructTy(llvm::LLVMContext& C) {
  if (auto* ty = llvm::StructType::getTypeByName(C, "BucleArcTypeDesc")) return ty;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  // { ptr typeName, i64 payloadSize, ptr destructor, ptr copy, ptr trace, ptr repr }
  return llvm::StructType::create(C, {ptrTy, i64Ty, ptrTy, ptrTy, ptrTy, ptrTy},
                                  "BucleArcTypeDesc");
}

static llvm::GlobalVariable* getOrCreateArcRegistry(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("bucle_arc_registry")) return G;
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* arrTy = llvm::ArrayType::get(ptrTy, 64);
  return new llvm::GlobalVariable(M, arrTy, false, llvm::GlobalValue::InternalLinkage,
                                  llvm::ConstantAggregateZero::get(arrTy),
                                  "bucle_arc_registry");
}

static llvm::GlobalVariable* getOrCreateArcCount(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("bucle_arc_count")) return G;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  // Starts at 1: type_id 0 is reserved as "unregistered".
  return new llvm::GlobalVariable(M, i32Ty, false, llvm::GlobalValue::InternalLinkage,
                                  llvm::ConstantInt::get(i32Ty, 1), "bucle_arc_count");
}

// bucle_arc_register_type(ptr desc) -> i32
// Stores desc in the next registry slot; returns the assigned type_id (>= 1).
static void defineBucleArcRegisterTypeBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_register_type");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* regG   = getOrCreateArcRegistry(M, C);
  auto* countG = getOrCreateArcCount(M, C);
  auto* arrTy  = llvm::ArrayType::get(ptrTy, 64);
  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* count  = B.CreateLoad(i32Ty, countG, "count");
  auto* idxI64 = B.CreateSExt(count, i64Ty, "idx");
  auto* slot   = B.CreateInBoundsGEP(arrTy, regG, {zero32, idxI64}, "slot");
  B.CreateStore(W->getArg(0), slot);
  B.CreateStore(B.CreateAdd(count, llvm::ConstantInt::get(i32Ty, 1)), countG);
  B.CreateRet(count);
}

// bucle_arc_alloc(i32 type_id) -> ptr
// malloc(16 + payloadSize), initialises header, returns payload pointer (header+16).
static void defineBucleArcAllocBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_alloc");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty   = llvm::Type::getInt8Ty(C);
  auto* i32Ty  = llvm::Type::getInt32Ty(C);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* ptrTy  = llvm::PointerType::get(i8Ty, 0);
  auto* hdrTy  = getBucleArcHeaderStructTy(C);
  auto* descTy = getBucleArcTypeDescStructTy(C);
  auto* regG   = getOrCreateArcRegistry(M, C);
  auto* arrTy  = llvm::ArrayType::get(ptrTy, 64);
  auto* mallocF = getOrCreateMalloc(M, C);
  auto* zero32  = llvm::ConstantInt::get(i32Ty, 0);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* type_id = W->getArg(0);
  auto* idxI64  = B.CreateSExt(type_id, i64Ty, "idx");
  auto* slot    = B.CreateInBoundsGEP(arrTy, regG, {zero32, idxI64}, "slot");
  auto* desc    = B.CreateLoad(ptrTy, slot, "desc");
  auto* szPtr   = B.CreateStructGEP(descTy, desc, 1, "szp");
  auto* pSize   = B.CreateLoad(i64Ty, szPtr, "psize");
  auto* total   = B.CreateAdd(llvm::ConstantInt::get(i64Ty, 16), pSize, "total");
  auto* hdr     = B.CreateCall(mallocF, {total}, "hdr");
  B.CreateStore(llvm::ConstantInt::get(i64Ty, 1), B.CreateStructGEP(hdrTy, hdr, 0));
  B.CreateStore(type_id,                           B.CreateStructGEP(hdrTy, hdr, 1));
  B.CreateStore(llvm::ConstantInt::get(i32Ty, 0), B.CreateStructGEP(hdrTy, hdr, 2));
  auto* payload = B.CreateGEP(i8Ty, hdr, {llvm::ConstantInt::get(i64Ty, 16)}, "payload");
  B.CreateRet(payload);
}

// bucle_arc_retain(ptr userPtr) -> ptr
// Null-safe. Increments header->refcount; returns userPtr.
// Atomicity: replace load/add/store with atomicrmw add to enable thread safety.
static void defineBucleArcRetainBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_retain");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* hdrTy = getBucleArcHeaderStructTy(C);
  auto* null  = llvm::ConstantPointerNull::get(ptrTy);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",    W);
  auto* doBB    = llvm::BasicBlock::Create(C, "do_retain", W);
  auto* exitBB  = llvm::BasicBlock::Create(C, "exit",      W);
  llvm::IRBuilder<> B(entryBB);
  auto* userPtr = W->getArg(0);
  B.CreateCondBr(B.CreateICmpEQ(userPtr, null), exitBB, doBB);
  B.SetInsertPoint(doBB);
  auto* hdr = B.CreateGEP(i8Ty, userPtr, {llvm::ConstantInt::get(i64Ty, -16)}, "hdr");
  auto* rcp = B.CreateStructGEP(hdrTy, hdr, 0, "rcp");
  auto* rc  = B.CreateLoad(i64Ty, rcp, "rc");
  B.CreateStore(B.CreateAdd(rc, llvm::ConstantInt::get(i64Ty, 1)), rcp);
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRet(userPtr);
}

// bucle_arc_release(ptr userPtr) -> void
// Null-safe. Decrements header->refcount; at zero calls destructor then frees.
// Atomicity: replace load/sub/store with atomicrmw sub to enable thread safety.
static void defineBucleArcReleaseBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_release");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty   = llvm::Type::getInt8Ty(C);
  auto* i32Ty  = llvm::Type::getInt32Ty(C);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* ptrTy  = llvm::PointerType::get(i8Ty, 0);
  auto* voidTy = llvm::Type::getVoidTy(C);
  auto* hdrTy  = getBucleArcHeaderStructTy(C);
  auto* descTy = getBucleArcTypeDescStructTy(C);
  auto* regG   = getOrCreateArcRegistry(M, C);
  auto* arrTy  = llvm::ArrayType::get(ptrTy, 64);
  auto* freeF  = getOrCreateFree(M, C);
  auto* null   = llvm::ConstantPointerNull::get(ptrTy);
  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  auto* dtorFnTy = llvm::FunctionType::get(voidTy, {ptrTy}, false);
  auto* entryBB    = llvm::BasicBlock::Create(C, "entry",      W);
  auto* doRelBB    = llvm::BasicBlock::Create(C, "do_release",  W);
  auto* freeBB     = llvm::BasicBlock::Create(C, "do_free",     W);
  auto* callDtorBB = llvm::BasicBlock::Create(C, "call_dtor",   W);
  auto* skipDtorBB = llvm::BasicBlock::Create(C, "skip_dtor",   W);
  auto* exitBB     = llvm::BasicBlock::Create(C, "exit",        W);
  llvm::IRBuilder<> B(entryBB);
  auto* userPtr = W->getArg(0);
  B.CreateCondBr(B.CreateICmpEQ(userPtr, null), exitBB, doRelBB);
  B.SetInsertPoint(doRelBB);
  auto* hdr = B.CreateGEP(i8Ty, userPtr, {llvm::ConstantInt::get(i64Ty, -16)}, "hdr");
  auto* rcp = B.CreateStructGEP(hdrTy, hdr, 0, "rcp");
  auto* rc  = B.CreateLoad(i64Ty, rcp, "rc");
  auto* rc1 = B.CreateSub(rc, llvm::ConstantInt::get(i64Ty, 1), "rc1");
  B.CreateStore(rc1, rcp);
  B.CreateCondBr(B.CreateICmpEQ(rc1, llvm::ConstantInt::get(i64Ty, 0)), freeBB, exitBB);
  B.SetInsertPoint(freeBB);
  auto* tidp    = B.CreateStructGEP(hdrTy, hdr, 1, "tidp");
  auto* type_id = B.CreateLoad(i32Ty, tidp, "tid");
  auto* idxI64  = B.CreateSExt(type_id, i64Ty, "idx");
  auto* slot    = B.CreateInBoundsGEP(arrTy, regG, {zero32, idxI64}, "slot");
  auto* desc    = B.CreateLoad(ptrTy, slot, "desc");
  auto* dtorp   = B.CreateStructGEP(descTy, desc, 2, "dtorp");
  auto* dtor    = B.CreateLoad(ptrTy, dtorp, "dtor");
  B.CreateCondBr(B.CreateICmpEQ(dtor, null), skipDtorBB, callDtorBB);
  B.SetInsertPoint(callDtorBB);
  B.CreateCall(dtorFnTy, dtor, {userPtr});
  B.CreateBr(skipDtorBB);
  B.SetInsertPoint(skipDtorBB);
  B.CreateCall(freeF, {hdr});
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
}

// Introspection — each steps back 16 bytes to reach the header.

static void defineBucleArcTypeIdBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_type_id");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* hdrTy = getBucleArcHeaderStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* hdr = B.CreateGEP(llvm::Type::getInt8Ty(C), W->getArg(0),
                           {llvm::ConstantInt::get(i64Ty, -16)}, "hdr");
  B.CreateRet(B.CreateLoad(i32Ty, B.CreateStructGEP(hdrTy, hdr, 1)));
}

static void defineBucleArcRefcountBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_refcount");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* hdrTy = getBucleArcHeaderStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* hdr = B.CreateGEP(llvm::Type::getInt8Ty(C), W->getArg(0),
                           {llvm::ConstantInt::get(i64Ty, -16)}, "hdr");
  B.CreateRet(B.CreateLoad(i64Ty, B.CreateStructGEP(hdrTy, hdr, 0)));
}

static void defineBucleArcTypeDescBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_type_desc");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* regG  = getOrCreateArcRegistry(M, C);
  auto* arrTy = llvm::ArrayType::get(ptrTy, 64);
  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* idxI64 = B.CreateSExt(W->getArg(0), i64Ty, "idx");
  auto* slot   = B.CreateInBoundsGEP(arrTy, regG, {zero32, idxI64}, "slot");
  B.CreateRet(B.CreateLoad(ptrTy, slot));
}

// ============================================================
// BUBAS runtime — printf wrappers for the BUBAS language.
// Each definer only fires when the function is already declared (no body),
// so they are no-ops for PASCALLI and other languages.
// ============================================================

// BubasString struct type: { i64 len, ptr data }
// Simpler than PascalString (no capacity field; BUBAS strings are immutable).
static llvm::StructType* getBubasStringStructTy(llvm::LLVMContext& C) {
  if (auto* ty = llvm::StructType::getTypeByName(C, "BubasString")) return ty;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return llvm::StructType::create(C, {i64Ty, ptrTy}, "BubasString");
}

static void defineBubasPrintNumberBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_print_number");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG    = getOrCreateCString(M, C, ".fmt.bubas.num", "%g");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), W->getArg(0)});
  B.CreateRetVoid();
}

static void defineBubasPrintStringBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_print_string");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* strTy = getBubasStringStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG    = getOrCreateCString(M, C, ".fmt.bubas.str", "%s");
  auto* data    = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 1), "data");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), data});
  B.CreateRetVoid();
}

static void defineBubasPrintNewlineBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_print_newline");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG    = getOrCreateCString(M, C, ".fmt.bubas.nl", "\n");
  B.CreateCall(printfF, {cStringPtr(B, fmtG)});
  B.CreateRetVoid();
}

static void defineBubasPrintTabBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_print_tab");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* printfF = getOrCreatePrintf(M, C);
  // Simple tab: advance to a fixed column by printing spaces.
  // Full ZX-Spectrum tab-zone tracking would require a global column counter;
  // for BIR-1 use a single tab character as a pragmatic approximation.
  auto* fmtG    = getOrCreateCString(M, C, ".fmt.bubas.tab", "\t");
  B.CreateCall(printfF, {cStringPtr(B, fmtG)});
  B.CreateRetVoid();
}

static void defineBubasPowBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_pow");
  if (!W || !W->empty()) return;
  auto& C  = M.getContext();
  auto* f64 = llvm::Type::getDoubleTy(C);
  // Delegate to libm pow(double,double) -> double.
  llvm::Function* powFn = M.getFunction("pow");
  if (!powFn) {
    auto* powTy = llvm::FunctionType::get(f64, {f64, f64}, false);
    powFn = llvm::Function::Create(
        powTy, llvm::Function::ExternalLinkage, "pow", &M);
  }
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateCall(powFn, {W->getArg(0), W->getArg(1)}));
}

// ---- BUBAS string runtime (BIR-6) ----

static llvm::Function* getOrCreateSnprintf(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* F = M.getFunction("snprintf")) return F;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* FT    = llvm::FunctionType::get(i32Ty, {i8Ptr, i64Ty, i8Ptr}, true);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, "snprintf", &M);
}

static llvm::Function* getOrCreateAtof(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* F = M.getFunction("atof")) return F;
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* FT    = llvm::FunctionType::get(f64Ty, {i8Ptr}, false);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, "atof", &M);
}

static llvm::Function* getOrCreateStrcmp(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* F = M.getFunction("strcmp")) return F;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* FT    = llvm::FunctionType::get(i32Ty, {i8Ptr, i8Ptr}, false);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, "strcmp", &M);
}

static llvm::GlobalVariable* getOrCreateBubasStringTypeId(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBubasStringTypeId")) return G;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  return new llvm::GlobalVariable(M, i32Ty, false, llvm::GlobalValue::InternalLinkage,
                                  llvm::ConstantInt::get(i32Ty, 0), "kBubasStringTypeId");
}

static llvm::GlobalVariable* getOrCreateBubasStringDesc(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBubasStringDesc")) return G;
  auto* ptrTy  = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* descTy = getBucleArcTypeDescStructTy(C);
  auto* null   = llvm::ConstantPointerNull::get(ptrTy);
  auto* typeNameG = getOrCreateCString(M, C, ".str.bubas_typename", "bubas_string");
  auto* dtorFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy}, false);
  auto* dtorF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("bubas_string_arc_destructor", dtorFT).getCallee());
  auto* descVal = llvm::ConstantStruct::get(descTy,
      {typeNameG,
       llvm::ConstantInt::get(i64Ty, 16),  // payloadSize = sizeof(BubasString) = 16
       dtorF,
       null, null, null});
  return new llvm::GlobalVariable(M, descTy, /*isConstant=*/true,
                                  llvm::GlobalValue::InternalLinkage,
                                  descVal, "kBubasStringDesc");
}

static llvm::Function* getOrCreateBubasStringAlloc(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "bubas_string_alloc", ptrTy, {llvm::Type::getInt64Ty(C)});
}

static llvm::Function* getOrCreateBubasStringFromCstr(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "bubas_string_from_cstr", ptrTy,
                          {ptrTy, llvm::Type::getInt64Ty(C)});
}

// bubas_string_arc_destructor(ptr s) -> void
// Called by bucle_arc_release when the BubasString refcount reaches zero.
static void defineBubasStringArcDestructorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_string_arc_destructor");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* strTy = getBubasStringStructTy(C);
  auto* freeF = getOrCreateFree(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 1), "data");
  B.CreateCall(freeF, {data});
  B.CreateRetVoid();
}

// bubas_strings_init() -> void
// Idempotent: registers the BubasString type only if not yet registered
// (kBubasStringTypeId == 0). Safe to call multiple times.
static void defineBubasStringsInitBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_strings_init");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* regF  = getOrCreateBucleArcRegisterType(M, C);
  auto* descG = getOrCreateBubasStringDesc(M, C);
  auto* tidG  = getOrCreateBubasStringTypeId(M, C);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",  W);
  auto* doRegBB = llvm::BasicBlock::Create(C, "do_reg", W);
  auto* exitBB  = llvm::BasicBlock::Create(C, "exit",   W);
  llvm::IRBuilder<> B(entryBB);
  auto* tid = B.CreateLoad(i32Ty, tidG, "tid");
  B.CreateCondBr(B.CreateICmpNE(tid, llvm::ConstantInt::get(i32Ty, 0)), exitBB, doRegBB);
  B.SetInsertPoint(doRegBB);
  auto* newTid = B.CreateCall(regF, {descG}, "new_tid");
  B.CreateStore(newTid, tidG);
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
}

// bubas_string_alloc(i64 len) -> ptr
// Allocates an ARC-managed BubasString with a data buffer of len+1 bytes; len field = 0.
static void defineBubasStringAllocBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_string_alloc");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty    = llvm::Type::getInt8Ty(C);
  auto* i32Ty   = llvm::Type::getInt32Ty(C);
  auto* i64Ty   = llvm::Type::getInt64Ty(C);
  auto* strTy   = getBubasStringStructTy(C);
  auto* mallocF = getOrCreateMalloc(M, C);
  auto* allocF  = getOrCreateBucleArcAlloc(M, C);
  auto* tidG    = getOrCreateBubasStringTypeId(M, C);
  auto* initFT  = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {}, false);
  auto* initF   = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("bubas_strings_init", initFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateCall(initF, {});
  auto* tid    = B.CreateLoad(i32Ty, tidG, "tid");
  auto* s      = B.CreateCall(allocF, {tid}, "s");
  B.CreateStore(llvm::ConstantInt::get(i64Ty, 0), B.CreateStructGEP(strTy, s, 0));
  auto* dataSz = B.CreateAdd(W->getArg(0), llvm::ConstantInt::get(i64Ty, 1), "dsz");
  auto* data   = B.CreateCall(mallocF, {dataSz}, "data");
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0), data);
  B.CreateStore(data, B.CreateStructGEP(strTy, s, 1));
  B.CreateRet(s);
}

// bubas_string_from_cstr(ptr cstr, i64 len) -> ptr
static void defineBubasStringFromCstrBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_string_from_cstr");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty    = llvm::Type::getInt8Ty(C);
  auto* i8Ptr   = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty   = llvm::Type::getInt64Ty(C);
  auto* strTy   = getBubasStringStructTy(C);
  auto* allocF  = getOrCreateBubasStringAlloc(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* len  = W->getArg(1);
  auto* s    = B.CreateCall(allocF, {len}, "s");
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, s, 1), "data");
  B.CreateCall(memcpyF, {data, W->getArg(0), len});
  auto* term = B.CreateGEP(i8Ty, data, {len}, "term");
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0), term);
  B.CreateStore(len, B.CreateStructGEP(strTy, s, 0));
  B.CreateRet(s);
}

// bubas_string_concat(ptr a, ptr b) -> ptr
static void defineBubasStringConcatBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_string_concat");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty    = llvm::Type::getInt8Ty(C);
  auto* i8Ptr   = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty   = llvm::Type::getInt64Ty(C);
  auto* strTy   = getBubasStringStructTy(C);
  auto* allocF  = getOrCreateBubasStringAlloc(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* a      = W->getArg(0);
  auto* b      = W->getArg(1);
  auto* aLen   = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, a, 0), "alen");
  auto* bLen   = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, b, 0), "blen");
  auto* newLen = B.CreateAdd(aLen, bLen, "newlen");
  auto* r      = B.CreateCall(allocF, {newLen}, "r");
  auto* rData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, r, 1), "rdata");
  auto* aData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, a, 1), "adata");
  B.CreateCall(memcpyF, {rData, aData, aLen});
  auto* rData2 = B.CreateGEP(i8Ty, rData, {aLen}, "rdata2");
  auto* bData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, b, 1), "bdata");
  B.CreateCall(memcpyF, {rData2, bData, bLen});
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0),
                B.CreateGEP(i8Ty, rData, {newLen}, "term"));
  B.CreateStore(newLen, B.CreateStructGEP(strTy, r, 0));
  B.CreateRet(r);
}

// bubas_chr(f64 code) -> ptr   (CHR$)
// Returns a single-character BubasString for the character with the given code.
static void defineBubasChrBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_chr");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty   = llvm::Type::getInt8Ty(C);
  auto* i8Ptr  = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* strTy  = getBubasStringStructTy(C);
  auto* allocF = getOrCreateBubasStringAlloc(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* s    = B.CreateCall(allocF, {llvm::ConstantInt::get(i64Ty, 1)}, "s");
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, s, 1), "data");
  auto* ch   = B.CreateTrunc(B.CreateFPToSI(W->getArg(0), i64Ty), i8Ty, "ch");
  B.CreateStore(ch, data);
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0),
                B.CreateGEP(i8Ty, data, {llvm::ConstantInt::get(i64Ty, 1)}, "term"));
  B.CreateStore(llvm::ConstantInt::get(i64Ty, 1), B.CreateStructGEP(strTy, s, 0));
  B.CreateRet(s);
}

// bubas_str_fn(f64 n) -> ptr   (STR$)
// Converts a number to its string representation using the "%g" format.
static void defineBubasStrFnBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_str_fn");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty      = llvm::Type::getInt8Ty(C);
  auto* i8Ptr     = llvm::PointerType::get(i8Ty, 0);
  auto* i32Ty     = llvm::Type::getInt32Ty(C);
  auto* i64Ty     = llvm::Type::getInt64Ty(C);
  auto* snprintfF = getOrCreateSnprintf(M, C);
  auto* fromCstrF = getOrCreateBubasStringFromCstr(M, C);
  auto* fmtG      = getOrCreateCString(M, C, ".fmt.bubas.str_fn", "%g");
  auto* bufTy     = llvm::ArrayType::get(i8Ty, 32);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* buf    = B.CreateAlloca(bufTy, nullptr, "buf");
  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  auto* bufPtr = B.CreateInBoundsGEP(bufTy, buf, {zero32, zero32}, "bufptr");
  auto* len32  = B.CreateCall(snprintfF,
                               {bufPtr, llvm::ConstantInt::get(i64Ty, 32),
                                cStringPtr(B, fmtG), W->getArg(0)}, "len32");
  auto* len    = B.CreateSExt(len32, i64Ty, "len");
  B.CreateRet(B.CreateCall(fromCstrF, {bufPtr, len}));
}

// bubas_code(ptr s) -> f64   (CODE)
// Returns the numeric code of the first character of the string.
static void defineBubasCodeBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_code");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* strTy = getBubasStringStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 1), "data");
  auto* ch   = B.CreateLoad(i8Ty, data, "ch");
  B.CreateRet(B.CreateSIToFP(B.CreateZExt(ch, i64Ty), f64Ty));
}

// bubas_val(ptr s) -> f64   (VAL)
// Converts the string to a floating-point number via atof.
static void defineBubasValBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_val");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* strTy = getBubasStringStructTy(C);
  auto* atofF = getOrCreateAtof(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 1), "data");
  B.CreateRet(B.CreateCall(atofF, {data}));
}

// bubas_string_cmp(ptr a, ptr b) -> f64
// Returns negative/zero/positive (as f64) matching strcmp semantics.
// Callers map the result to boolean 1.0/0.0 using comparison operators.
static void defineBubasStringCmpBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_string_cmp");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty    = llvm::Type::getInt8Ty(C);
  auto* i8Ptr   = llvm::PointerType::get(i8Ty, 0);
  auto* i32Ty   = llvm::Type::getInt32Ty(C);
  auto* f64Ty   = llvm::Type::getDoubleTy(C);
  auto* strTy   = getBubasStringStructTy(C);
  auto* strcmpF = getOrCreateStrcmp(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* aData = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 1), "adata");
  auto* bData = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(1), 1), "bdata");
  auto* cmp   = B.CreateCall(strcmpF, {aData, bData}, "cmp");
  B.CreateRet(B.CreateSIToFP(cmp, f64Ty));
}

// ---- BUBAS I/O + math runtime (BIR-8) ----

// bubas_input_number() -> f64
// Reads one f64 from stdin via scanf; returns the value.
static void defineBubasInputNumberBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_input_number");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* f64Ty  = llvm::Type::getDoubleTy(C);
  auto* scanfF = getOrCreateScanf(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* slot  = B.CreateAlloca(f64Ty, nullptr, "val");
  auto* fmtG  = getOrCreateCString(M, C, ".fmt.bubas.in.f64", "%lf");
  B.CreateCall(scanfF, {cStringPtr(B, fmtG), slot});
  B.CreateRet(B.CreateLoad(f64Ty, slot));
}

// bubas_read_string() -> ptr (ARC BubasString*)
// Reads one whitespace-delimited token from stdin; returns an ARC-managed string.
static void defineBubasReadStringBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_read_string");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* bufTy = llvm::ArrayType::get(i8Ty, 256);
  auto* bufG  = new llvm::GlobalVariable(
      M, bufTy, false, llvm::GlobalValue::PrivateLinkage,
      llvm::ConstantAggregateZero::get(bufTy), "_bubas_read_str_buf");
  bufG->setAlignment(llvm::MaybeAlign(1));
  auto* scanfF   = getOrCreateScanf(M, C);
  auto* fromCstr = getOrCreateBubasStringFromCstr(M, C);
  auto* strlenFT = llvm::FunctionType::get(i64Ty, {i8Ptr}, false);
  auto* strlenF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("strlen", strlenFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* zero32 = llvm::ConstantInt::get(llvm::Type::getInt32Ty(C), 0);
  auto* bufPtr = B.CreateInBoundsGEP(bufTy, bufG, {zero32, zero32});
  auto* fmtG   = getOrCreateCString(M, C, ".fmt.bubas.in.str", " %255s");
  B.CreateCall(scanfF, {cStringPtr(B, fmtG), bufPtr});
  auto* len    = B.CreateCall(strlenF, {bufPtr}, "len");
  B.CreateRet(B.CreateCall(fromCstr, {bufPtr, len}));
}

// bubas_sgn(f64 x) -> f64
// Returns 1.0 if x > 0, -1.0 if x < 0, 0.0 if x == 0.
static void defineBubasSgnBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_sgn");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* x = W->getArg(0);
  auto* zero  = llvm::ConstantFP::get(f64Ty, 0.0);
  auto* one   = llvm::ConstantFP::get(f64Ty, 1.0);
  auto* mone  = llvm::ConstantFP::get(f64Ty, -1.0);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* gtZ = B.CreateFCmpOGT(x, zero, "gtZ");
  auto* ltZ = B.CreateFCmpOLT(x, zero, "ltZ");
  auto* r   = B.CreateSelect(gtZ, one, B.CreateSelect(ltZ, mone, zero));
  B.CreateRet(r);
}

// bubas_rnd() -> f64
// Returns a pseudo-random number in [0, 1) using C stdlib rand().
static void defineBubasRndBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_rnd");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* randFT = llvm::FunctionType::get(i32Ty, {}, false);
  auto* randF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("rand", randFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* r     = B.CreateCall(randF, {}, "r");
  auto* rf    = B.CreateSIToFP(r, f64Ty, "rf");
  // Scale: 1.0 / (RAND_MAX + 1) = 1.0 / 2147483648.0
  auto* scale = llvm::ConstantFP::get(f64Ty, 1.0 / 2147483648.0);
  B.CreateRet(B.CreateFMul(rf, scale));
}

// bubas_rng_init() -> void
// Seeds the C stdlib RNG with a fixed seed for deterministic execution.
static void defineBubasRngInitBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_rng_init");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i32Ty  = llvm::Type::getInt32Ty(C);
  auto* srandFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {i32Ty}, false);
  auto* srandF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("srand", srandFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateCall(srandF, {llvm::ConstantInt::get(i32Ty, 42)});
  B.CreateRetVoid();
}

// bubas_error(i64 code) -> void [noreturn]
// Prints "? Error N\n" and terminates the process with exit(1).
static void defineBubasErrorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_error");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i32Ty  = llvm::Type::getInt32Ty(C);
  auto* voidTy = llvm::Type::getVoidTy(C);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* exitFT  = llvm::FunctionType::get(voidTy, {i32Ty}, false);
  auto* exitF   = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("exit", exitFT).getCallee());
  exitF->addFnAttr(llvm::Attribute::NoReturn);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.bubas.err", "? Error %lld\n");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), W->getArg(0)});
  B.CreateCall(exitF, {llvm::ConstantInt::get(i32Ty, 1)});
  B.CreateUnreachable();
}

} // namespace

void materializeBuiltinRuntime(llvm::Module& module) {
  defineWriteI64BodyIfNeeded(module);
  defineWriteF64BodyIfNeeded(module);
  defineWriteBoolBodyIfNeeded(module);
  defineWriteCStrBodyIfNeeded(module);
  defineWriteCharI64BodyIfNeeded(module);
  defineWriteNewlineBodyIfNeeded(module);
  defineReadLineBodyIfNeeded(module);
  defineReadI64BodyIfNeeded(module);
  defineReadF64BodyIfNeeded(module);
  definePascalAbsI64BodyIfNeeded(module);
  definePascalAbsF64BodyIfNeeded(module);
  definePascalSqrtBodyIfNeeded(module);
  definePascalTruncBodyIfNeeded(module);
  definePascalRoundBodyIfNeeded(module);
  definePascalOrdBoolBodyIfNeeded(module);
  // String runtime (L1a + L1b) — dependency order:
  //   from_literal/concat/copy_heap declare pascal_string_alloc;
  //   pascal_string_alloc (when filled) declares pascal_strings_init;
  //   pascal_strings_init (when filled) creates kPascalStringDesc which declares
  //   pascal_string_arc_destructor. Each body-filler runs after its function is declared.
  definePascalStringFreeBodyIfNeeded(module);
  definePascalStringFromLiteralBodyIfNeeded(module);   // declares pascal_string_alloc
  definePascalStringConcatBodyIfNeeded(module);         // declares pascal_string_alloc
  definePascalStringCopyHeapBodyIfNeeded(module);       // declares pascal_string_copy
  definePascalStringAllocBodyIfNeeded(module);          // fills alloc; declares pascal_strings_init
  definePascalStringCopyBodyIfNeeded(module);           // fills copy
  definePascalStringsInitBodyIfNeeded(module);          // fills init; declares pascal_string_arc_destructor
  definePascalStringArcDestructorBodyIfNeeded(module);  // fills destructor
  definePascalStringLengthBodyIfNeeded(module);
  definePascalStringPosBodyIfNeeded(module);
  definePascalStringEqBodyIfNeeded(module);
  definePascalStringInsertBodyIfNeeded(module);
  definePascalStringDeleteBodyIfNeeded(module);
  definePascalSetFillRangeBodyIfNeeded(module);
  // BUBAS I/O runtime — no-ops for non-BUBAS programs (only fires when declared).
  defineBubasPrintNumberBodyIfNeeded(module);
  defineBubasPrintStringBodyIfNeeded(module);
  defineBubasPrintNewlineBodyIfNeeded(module);
  defineBubasPrintTabBodyIfNeeded(module);
  defineBubasPowBodyIfNeeded(module);
  // BUBAS string runtime (BIR-6) — dependency order mirrors the PASCALLI string setup:
  //   from_cstr/concat/chr/str_fn declare bubas_string_alloc;
  //   bubas_string_alloc (when filled) declares bubas_strings_init;
  //   bubas_strings_init (when filled) creates kBubasStringDesc which declares
  //   bubas_string_arc_destructor. Each body-filler runs after its function is declared.
  defineBubasStringFromCstrBodyIfNeeded(module);      // declares bubas_string_alloc
  defineBubasStringConcatBodyIfNeeded(module);         // declares bubas_string_alloc
  defineBubasChrBodyIfNeeded(module);                  // declares bubas_string_alloc
  defineBubasStrFnBodyIfNeeded(module);                // declares bubas_string_from_cstr
  defineBubasStringAllocBodyIfNeeded(module);          // fills alloc; declares bubas_strings_init; declares bucle_arc_alloc
  defineBubasStringsInitBodyIfNeeded(module);          // fills init; declares bubas_string_arc_destructor; declares bucle_arc_register_type
  defineBubasStringArcDestructorBodyIfNeeded(module);  // fills destructor
  defineBubasCodeBodyIfNeeded(module);
  defineBubasValBodyIfNeeded(module);
  defineBubasStringCmpBodyIfNeeded(module);
  // BUBAS I/O + math runtime (BIR-8) — lazy: only fills bodies that were declared.
  defineBubasInputNumberBodyIfNeeded(module);
  defineBubasReadStringBodyIfNeeded(module);   // may declare bubas_string_from_cstr for the first time
  // Re-run the from_cstr→alloc→init→destructor chain so any declarations made by
  // defineBubasReadStringBodyIfNeeded are filled (idempotent — no-ops if already filled above):
  defineBubasStringFromCstrBodyIfNeeded(module);
  defineBubasStringAllocBodyIfNeeded(module);
  defineBubasStringsInitBodyIfNeeded(module);
  defineBubasStringArcDestructorBodyIfNeeded(module);
  defineBubasSgnBodyIfNeeded(module);
  defineBubasRndBodyIfNeeded(module);
  defineBubasRngInitBodyIfNeeded(module);
  defineBubasErrorBodyIfNeeded(module);
  // ARC runtime (B0): lazy — bodies filled only if the function was declared above
  // (by PASCALLI string alloc, BUBAS string alloc, or both). Must run after ALL
  // language string functions so every declaration is visible.
  defineBucleArcRegisterTypeBodyIfNeeded(module);
  defineBucleArcAllocBodyIfNeeded(module);
  defineBucleArcRetainBodyIfNeeded(module);
  defineBucleArcReleaseBodyIfNeeded(module);
  defineBucleArcTypeIdBodyIfNeeded(module);
  defineBucleArcRefcountBodyIfNeeded(module);
  defineBucleArcTypeDescBodyIfNeeded(module);
}

} // namespace bucle::runtime
