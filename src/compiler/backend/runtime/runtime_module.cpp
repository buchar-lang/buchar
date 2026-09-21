// =============================================
// File: src\compiler\backend\runtime\runtime_module.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/backend/runtime/runtime_module.hpp>

#include <bucle/compiler/backend/runtime/llvm_runtime.hpp>

#include <llvm/ADT/STLExtras.h>
#include <llvm/ADT/StringExtras.h>
#include <llvm/ADT/StringRef.h>
#include <llvm/IR/DerivedTypes.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/GlobalValue.h>
#include <llvm/IR/GlobalVariable.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Type.h>
#include <llvm/Linker/Linker.h>
#include <llvm/Support/Casting.h>
#include <llvm/Support/raw_ostream.h>

#include <set>
#include <utility>
#include <vector>

namespace bucle::runtime {

namespace {

// Named structs currently being described, so a self-referential type is cut at
// the point it closes the cycle instead of recursing forever.
TypeDesc describeTypeImpl(const llvm::Type& type, std::set<std::string>& active);

TypeDesc describeStruct(const llvm::StructType& type,
                        std::set<std::string>& active) {
  TypeDesc desc;
  desc.kind    = TypeDesc::Kind::Struct;
  desc.packed  = type.isPacked();
  desc.literal = type.isLiteral();

  if (!desc.literal && type.hasName()) desc.name = type.getName().str();

  // A body-less description is the forward reference: either an opaque struct,
  // or a named struct already on the description stack.
  if (type.isOpaque()) return desc;
  if (!desc.name.empty() && !active.insert(desc.name).second) return desc;

  desc.elements.reserve(type.getNumElements());
  for (llvm::Type* element : type.elements())
    desc.elements.push_back(describeTypeImpl(*element, active));

  if (!desc.name.empty()) active.erase(desc.name);
  return desc;
}

TypeDesc describeTypeImpl(const llvm::Type& type, std::set<std::string>& active) {
  TypeDesc desc;
  switch (type.getTypeID()) {
    case llvm::Type::VoidTyID:      desc.kind = TypeDesc::Kind::Void;     break;
    case llvm::Type::HalfTyID:      desc.kind = TypeDesc::Kind::Half;     break;
    case llvm::Type::BFloatTyID:    desc.kind = TypeDesc::Kind::BFloat;   break;
    case llvm::Type::FloatTyID:     desc.kind = TypeDesc::Kind::Float;    break;
    case llvm::Type::DoubleTyID:    desc.kind = TypeDesc::Kind::Double;   break;
    case llvm::Type::X86_FP80TyID:  desc.kind = TypeDesc::Kind::X86FP80;  break;
    case llvm::Type::FP128TyID:     desc.kind = TypeDesc::Kind::FP128;    break;
    case llvm::Type::PPC_FP128TyID: desc.kind = TypeDesc::Kind::PPCFP128; break;

    case llvm::Type::IntegerTyID:
      desc.kind  = TypeDesc::Kind::Integer;
      desc.width = llvm::cast<llvm::IntegerType>(type).getBitWidth();
      break;

    case llvm::Type::PointerTyID:
      desc.kind  = TypeDesc::Kind::Pointer;
      desc.width = type.getPointerAddressSpace();
      break;

    case llvm::Type::StructTyID:
      desc = describeStruct(llvm::cast<llvm::StructType>(type), active);
      break;

    case llvm::Type::ArrayTyID: {
      const auto& array = llvm::cast<llvm::ArrayType>(type);
      desc.kind  = TypeDesc::Kind::Array;
      desc.count = array.getNumElements();
      desc.elements.push_back(describeTypeImpl(*array.getElementType(), active));
      break;
    }

    case llvm::Type::FixedVectorTyID:
    case llvm::Type::ScalableVectorTyID: {
      const auto& vector = llvm::cast<llvm::VectorType>(type);
      desc.kind = (type.getTypeID() == llvm::Type::FixedVectorTyID)
                      ? TypeDesc::Kind::FixedVector
                      : TypeDesc::Kind::ScalableVector;
      desc.count = vector.getElementCount().getKnownMinValue();
      desc.elements.push_back(describeTypeImpl(*vector.getElementType(), active));
      break;
    }

    case llvm::Type::FunctionTyID: {
      const auto& fnType = llvm::cast<llvm::FunctionType>(type);
      desc.kind   = TypeDesc::Kind::Function;
      desc.varArg = fnType.isVarArg();
      desc.elements.reserve(fnType.getNumParams() + 1);
      desc.elements.push_back(describeTypeImpl(*fnType.getReturnType(), active));
      for (llvm::Type* param : fnType.params())
        desc.elements.push_back(describeTypeImpl(*param, active));
      break;
    }

    default:
      desc.kind = TypeDesc::Kind::Unsupported;
      break;
  }
  return desc;
}

llvm::StructType* materializeStruct(const TypeDesc& desc,
                                    llvm::LLVMContext& context) {
  if (desc.literal || desc.name.empty()) {
    std::vector<llvm::Type*> fields;
    fields.reserve(desc.elements.size());
    for (const TypeDesc& field : desc.elements) {
      llvm::Type* type = materializeType(field, context);
      if (!type) return nullptr;
      fields.push_back(type);
    }
    return llvm::StructType::get(context, fields, desc.packed);
  }

  // A named struct is identified by its name inside the target context. The
  // struct is created before its body is built so a self-referential field
  // resolves to the struct already under construction.
  if (auto* existing = llvm::StructType::getTypeByName(context, desc.name))
    return existing;
  auto* created = llvm::StructType::create(context, desc.name);
  if (desc.elements.empty()) return created;

  std::vector<llvm::Type*> fields;
  fields.reserve(desc.elements.size());
  for (const TypeDesc& field : desc.elements) {
    llvm::Type* type = materializeType(field, context);
    if (!type) return nullptr;
    fields.push_back(type);
  }
  created->setBody(fields, desc.packed);
  return created;
}

// BUCLE/RUNTIME-14. What a copy of the runtime may duplicate and what it may
// not. A local constant whose address the optimizer may merge is a literal, and
// a second copy of a literal is indistinguishable from the first. Anything else
// with an initializer - every mutable global, every constant whose address is
// significant, anything a sibling module could already name - is state the
// program observes by identity, and a second copy of it would silently split
// that state between the modules holding one.
bool isRuntimeState(const llvm::GlobalVariable& global) {
  if (!global.hasInitializer()) return false;
  if (global.hasAppendingLinkage()) return false;      // llvm.global_ctors & co.
  if (global.getName().starts_with("llvm.")) return false;
  return !(global.isConstant() && global.hasLocalLinkage() &&
           global.hasAtLeastLocalUnnamedAddr());
}

// Modules bind to runtime state by name, so a name LLVM had to invent or change
// - an unnamed global, or `name.N` after a collision inside one module - does not
// mean the same object in two modules materialized from different requirements.
bool bindableByName(const llvm::GlobalVariable& global) {
  if (!global.hasName()) return false;
  const llvm::StringRef name = global.getName();
  const std::size_t dot = name.rfind('.');
  if (dot == llvm::StringRef::npos || dot + 1 == name.size()) return true;
  return !llvm::all_of(name.substr(dot + 1), llvm::isDigit);
}

} // namespace

TypeDesc describeType(const llvm::Type& type) {
  std::set<std::string> active;
  return describeTypeImpl(type, active);
}

llvm::Type* materializeType(const TypeDesc& desc, llvm::LLVMContext& context) {
  switch (desc.kind) {
    case TypeDesc::Kind::Void:     return llvm::Type::getVoidTy(context);
    case TypeDesc::Kind::Half:     return llvm::Type::getHalfTy(context);
    case TypeDesc::Kind::BFloat:   return llvm::Type::getBFloatTy(context);
    case TypeDesc::Kind::Float:    return llvm::Type::getFloatTy(context);
    case TypeDesc::Kind::Double:   return llvm::Type::getDoubleTy(context);
    case TypeDesc::Kind::X86FP80:  return llvm::Type::getX86_FP80Ty(context);
    case TypeDesc::Kind::FP128:    return llvm::Type::getFP128Ty(context);
    case TypeDesc::Kind::PPCFP128: return llvm::Type::getPPC_FP128Ty(context);

    case TypeDesc::Kind::Integer:
      return desc.width ? llvm::Type::getIntNTy(context, desc.width) : nullptr;

    case TypeDesc::Kind::Pointer:
      return llvm::PointerType::get(context, desc.width);

    case TypeDesc::Kind::Struct:
      return materializeStruct(desc, context);

    case TypeDesc::Kind::Array: {
      if (desc.elements.size() != 1) return nullptr;
      llvm::Type* element = materializeType(desc.elements.front(), context);
      return element ? llvm::ArrayType::get(element, desc.count) : nullptr;
    }

    case TypeDesc::Kind::FixedVector: {
      if (desc.elements.size() != 1) return nullptr;
      llvm::Type* element = materializeType(desc.elements.front(), context);
      return element ? llvm::FixedVectorType::get(
                           element, static_cast<unsigned>(desc.count))
                     : nullptr;
    }

    case TypeDesc::Kind::ScalableVector: {
      if (desc.elements.size() != 1) return nullptr;
      llvm::Type* element = materializeType(desc.elements.front(), context);
      return element ? llvm::ScalableVectorType::get(
                           element, static_cast<unsigned>(desc.count))
                     : nullptr;
    }

    case TypeDesc::Kind::Function: {
      if (desc.elements.empty()) return nullptr;
      llvm::Type* returns = materializeType(desc.elements.front(), context);
      if (!returns) return nullptr;
      std::vector<llvm::Type*> params;
      params.reserve(desc.elements.size() - 1);
      for (std::size_t i = 1; i < desc.elements.size(); ++i) {
        llvm::Type* param = materializeType(desc.elements[i], context);
        if (!param) return nullptr;
        params.push_back(param);
      }
      return llvm::FunctionType::get(returns, params, desc.varArg);
    }

    case TypeDesc::Kind::Unsupported:
      break;
  }
  return nullptr;
}

void ProgramRuntimeRequirements::collectFrom(const llvm::Module& module) {
  for (const llvm::Function& fn : module) {
    if (!fn.isDeclaration()) continue;
    if (fn.isIntrinsic()) continue;
    if (!fn.hasName()) continue;

    llvm::StringRef name = fn.getName();
    if (name.starts_with("llvm.")) continue;

    // First description wins. Two modules disagreeing on a signature is an ABI
    // defect the runtime ABI audit reports against the descriptions; reproducing
    // it here would only turn a reported defect into a compile failure.
    const std::string key = name.str();
    if (functions_.count(key)) continue;
    functions_.emplace(key, describeType(*fn.getFunctionType()));
  }
}

void ProgramRuntimeRequirements::add(std::string name, TypeDesc type) {
  if (name.empty() || functions_.count(name)) return;
  functions_.emplace(std::move(name), std::move(type));
}

void ProgramRuntimeRequirements::mergeFrom(
    const ProgramRuntimeRequirements& other) {
  for (const auto& entry : other.functions()) add(entry.first, entry.second);
}

std::unique_ptr<llvm::Module> buildProgramRuntimeModule(
    llvm::LLVMContext& context,
    const ProgramRuntimeRequirements& requirements,
    const std::string& dataLayout) {
  auto module = std::make_unique<llvm::Module>("program_runtime", context);
  if (!dataLayout.empty()) module->setDataLayout(dataLayout);

  std::vector<std::string> declared;
  declared.reserve(requirements.functions().size());
  for (const auto& entry : requirements.functions()) {
    auto* fnType = llvm::dyn_cast_or_null<llvm::FunctionType>(
        materializeType(entry.second, context));
    if (!fnType) continue;
    llvm::Function::Create(fnType, llvm::GlobalValue::ExternalLinkage,
                           entry.first, module.get());
    declared.push_back(entry.first);
  }

  materializeBuiltinRuntime(*module);

  // A materializer is free to give a body local linkage, because per-module
  // materialization meant every caller lived in the same module. Here the
  // callers are the program's other modules, so a body that answers a collected
  // declaration has to stay visible to the link.
  for (const std::string& name : declared) {
    llvm::Function* fn = module->getFunction(name);
    if (!fn || fn->isDeclaration()) continue;
    if (!fn->hasLocalLinkage()) continue;
    fn->setLinkage(llvm::GlobalValue::ExternalLinkage);
    fn->setVisibility(llvm::GlobalValue::DefaultVisibility);
  }

  // BUCLE/RUNTIME-14: the program's other modules carry inlinable copies of
  // these bodies, and an inlined body reaches the runtime's state by name. The
  // state is therefore owned here and made visible to the link - including a
  // LinkOnceODR global no body in this module still references, which would
  // otherwise be discarded while a sibling module binds to it.
  for (llvm::GlobalVariable& global : module->globals()) {
    if (!isRuntimeState(global)) continue;
    if (!bindableByName(global)) {
      llvm::errs() << "program runtime: state global '" << global.getName()
                   << "' has no stable name, so the program's modules cannot "
                      "bind to one definition of it\n";
      return nullptr;
    }
    global.setLinkage(llvm::GlobalValue::ExternalLinkage);
    global.setVisibility(llvm::GlobalValue::DefaultVisibility);
    global.setComdat(nullptr);
  }

  // Requirements no materializer answered - CRT entry points nothing here calls,
  // and user functions defined in a sibling module - are simply dropped.
  std::vector<llvm::Function*> unused;
  for (llvm::Function& fn : *module)
    if (fn.isDeclaration() && fn.use_empty()) unused.push_back(&fn);
  for (llvm::Function* fn : unused) fn->eraseFromParent();

  return module;
}

bool injectInlinableRuntime(llvm::Module& module,
                            const ProgramRuntimeRequirements& requirements) {
  if (requirements.empty()) return true;

  std::unique_ptr<llvm::Module> runtime = buildProgramRuntimeModule(
      module.getContext(), requirements, module.getDataLayoutStr());
  if (!runtime) return false;
  if (!runtimeModuleHasDefinitions(*runtime)) return true;
  runtime->setTargetTriple(module.getTargetTriple());

  // Everything the program runtime module defines under an external name stays
  // defined only there: the copy keeps the body for the inliner and nothing else.
  // A LinkOnceODR or weak body is left as it is - the program runtime module does
  // not promise to emit one, and a folded COMDAT copy of code is harmless.
  for (llvm::Function& fn : *runtime) {
    if (fn.isDeclaration() || !fn.hasExternalLinkage()) continue;
    fn.setLinkage(llvm::GlobalValue::AvailableExternallyLinkage);
    fn.setComdat(nullptr);
  }

  // State is never copied; constructors run once, from the runtime module.
  std::vector<llvm::GlobalVariable*> dropped;
  for (llvm::GlobalVariable& global : runtime->globals()) {
    if (global.hasAppendingLinkage() || global.getName().starts_with("llvm.")) {
      dropped.push_back(&global);
      continue;
    }
    if (!global.hasInitializer() || !global.hasExternalLinkage()) continue;
    global.setInitializer(nullptr);
    global.setComdat(nullptr);
  }
  for (llvm::GlobalVariable* global : dropped) global->eraseFromParent();

  // LinkOnlyNeeded: a body enters the module only when the module declares it,
  // together with whatever that body reaches, so the copy is exactly the closure
  // of this module's own requirements.
  if (llvm::Linker::linkModules(module, std::move(runtime),
                                llvm::Linker::Flags::LinkOnlyNeeded)) {
    llvm::errs() << "program runtime: linking the inlinable runtime copy into '"
                 << module.getModuleIdentifier() << "' failed\n";
    return false;
  }
  return true;
}

bool runtimeModuleHasDefinitions(const llvm::Module& module) {
  for (const llvm::Function& fn : module)
    if (!fn.isDeclaration()) return true;
  for (const llvm::GlobalVariable& global : module.globals())
    if (global.hasInitializer()) return true;
  return false;
}

} // namespace bucle::runtime
