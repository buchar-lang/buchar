// =============================================
// File: src\compiler\backend\runtime\runtime_module.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/backend/runtime/runtime_module.hpp>

#include <bucle/compiler/backend/runtime/llvm_runtime.hpp>

#include <llvm/ADT/StringRef.h>
#include <llvm/IR/DerivedTypes.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/GlobalValue.h>
#include <llvm/IR/GlobalVariable.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Type.h>
#include <llvm/Support/Casting.h>

#include <set>
#include <utility>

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

  // Requirements no materializer answered - CRT entry points nothing here calls,
  // and user functions defined in a sibling module - are simply dropped.
  std::vector<llvm::Function*> unused;
  for (llvm::Function& fn : *module)
    if (fn.isDeclaration() && fn.use_empty()) unused.push_back(&fn);
  for (llvm::Function* fn : unused) fn->eraseFromParent();

  return module;
}

bool runtimeModuleHasDefinitions(const llvm::Module& module) {
  for (const llvm::Function& fn : module)
    if (!fn.isDeclaration()) return true;
  for (const llvm::GlobalVariable& global : module.globals())
    if (global.hasInitializer()) return true;
  return false;
}

} // namespace bucle::runtime
