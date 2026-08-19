// =============================================
// File: src\compiler\backend\runtime\runtime_fragment.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/backend/runtime/runtime_fragment.hpp>

#include <llvm/ADT/StringRef.h>
#include <llvm/Bitcode/BitcodeReader.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/GlobalValue.h>
#include <llvm/IR/GlobalVariable.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/Linker/Linker.h>
#include <llvm/Support/Error.h>
#include <llvm/Support/MemoryBuffer.h>

#include <memory>
#include <mutex>
#include <set>
#include <utility>

namespace bucle::runtime {

namespace {

std::mutex& fragmentMutex() {
  static std::mutex mutex;
  return mutex;
}

std::vector<RuntimeFragment>& fragmentRegistry() {
  static std::vector<RuntimeFragment> registry;
  return registry;
}

llvm::MemoryBufferRef fragmentBuffer(const RuntimeFragment& fragment,
                                     std::unique_ptr<llvm::MemoryBuffer>& owner) {
  llvm::StringRef bytes(reinterpret_cast<const char*>(fragment.bitcode),
                        fragment.bitcodeSize);
  owner = llvm::MemoryBuffer::getMemBuffer(bytes, fragment.name, false);
  return owner->getMemBufferRef();
}

// Names of every global value already present, so the ones the link brings in
// can be told apart afterwards without a second parse of the fragment.
std::set<std::string> globalValueNames(const llvm::Module& module) {
  std::set<std::string> names;
  for (const llvm::GlobalValue& value : module.global_values())
    if (value.hasName()) names.insert(value.getName().str());
  return names;
}

void internalizeUnrequested(llvm::Module& module,
                            const std::set<std::string>& before,
                            const std::set<std::string>& required) {
  for (llvm::GlobalValue& value : module.global_values()) {
    if (value.isDeclaration()) continue;          // never touch a CRT import
    if (!value.hasName()) continue;
    const std::string name = value.getName().str();
    if (required.count(name)) continue;           // an answered requirement
    if (before.count(name)) continue;             // the module's own definition
    if (value.hasLocalLinkage()) continue;
    value.setLinkage(llvm::GlobalValue::InternalLinkage);
  }
}

} // namespace

void registerRuntimeFragment(RuntimeFragment fragment) {
  std::lock_guard<std::mutex> lock(fragmentMutex());
  fragmentRegistry().push_back(std::move(fragment));
}

std::vector<RuntimeFragment> runtimeFragments() {
  std::lock_guard<std::mutex> lock(fragmentMutex());
  return fragmentRegistry();
}

bool linkRequiredRuntimeFragments(llvm::Module& module) {
  bool linkedAny = false;
  for (const RuntimeFragment& fragment : runtimeFragments()) {
    // A requirement is a symbol this fragment provides that the module has
    // declared and left empty - exactly the condition every IRBuilder
    // materializer uses, so a fragment and a definer are interchangeable to the
    // module that needs the symbol.
    std::set<std::string> required;
    for (const std::string& symbol : fragment.provides) {
      const llvm::Function* declared = module.getFunction(symbol);
      if (declared && declared->isDeclaration()) required.insert(symbol);
    }
    if (required.empty()) continue;

    std::unique_ptr<llvm::MemoryBuffer> owner;
    auto parsed = llvm::parseBitcodeFile(fragmentBuffer(fragment, owner),
                                         module.getContext());
    if (!parsed) {
      // The bytes are produced by our own build step, so a parse failure is a
      // build defect. Consume it and leave the declarations empty: the failure
      // then surfaces at IR verification with the undefined symbol named,
      // rather than as a silent miscompile.
      llvm::consumeError(parsed.takeError());
      continue;
    }

    // The fragment is built for the host by the same clang that builds the
    // compiler, but the destination's triple and layout are set by the backend.
    (*parsed)->setTargetTriple(module.getTargetTriple());
    (*parsed)->setDataLayout(module.getDataLayout());

    const std::set<std::string> before = globalValueNames(module);
    if (llvm::Linker::linkModules(module, std::move(*parsed),
                                  llvm::Linker::Flags::OverrideFromSrc))
      continue;

    internalizeUnrequested(module, before, required);
    linkedAny = true;
  }
  return linkedAny;
}

bool collectRuntimeFragmentExternals(std::vector<RuntimeFragmentExternals>& out,
                                     std::string& error) {
  llvm::LLVMContext context;
  for (const RuntimeFragment& fragment : runtimeFragments()) {
    std::unique_ptr<llvm::MemoryBuffer> owner;
    auto parsed = llvm::parseBitcodeFile(fragmentBuffer(fragment, owner), context);
    if (!parsed) {
      error = "fragment '" + fragment.name +
              "': embedded bitcode does not parse: " +
              llvm::toString(parsed.takeError());
      return false;
    }
    llvm::Module& module = **parsed;

    RuntimeFragmentExternals externals;
    externals.fragment = fragment.name;
    std::set<std::string> undefined;
    for (const llvm::Function& fn : module) {
      if (!fn.hasName() || !fn.isDeclaration() || fn.use_empty()) continue;
      if (!fn.isIntrinsic()) {
        undefined.insert(fn.getName().str());
        continue;
      }
      // The memory intrinsics are the one case where the bitcode understates
      // what the host must supply: the backend expands a non-constant-length
      // llvm.memcpy/memset/memmove into a call to the CRT function of the same
      // name. Every other intrinsic here lowers to instructions.
      const llvm::StringRef name = fn.getName();
      for (const char* crt : {"memcpy", "memset", "memmove"})
        if (name.starts_with(std::string("llvm.") + crt + "."))
          undefined.insert(crt);
    }
    externals.undefined.assign(undefined.begin(), undefined.end());
    for (const llvm::GlobalVariable& global : module.globals()) {
      if (!global.isDeclaration() || !global.hasName()) continue;
      externals.undefined.push_back(global.getName().str());
    }

    // A `provides` entry the fragment does not actually define is a registry
    // defect: the mechanism would select the fragment and still leave the
    // symbol undefined.
    for (const std::string& symbol : fragment.provides) {
      const llvm::Function* defined = module.getFunction(symbol);
      if (!defined || defined->isDeclaration())
        externals.missing.push_back(symbol);
    }
    out.push_back(std::move(externals));
  }
  return true;
}

} // namespace bucle::runtime
