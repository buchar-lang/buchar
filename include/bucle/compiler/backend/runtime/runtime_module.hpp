// =============================================
// File: include\bucle\compiler\backend\runtime\runtime_module.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_COMPILER_BACKEND_RUNTIME_RUNTIME_MODULE_HPP
#define BUCLE_COMPILER_BACKEND_RUNTIME_RUNTIME_MODULE_HPP

#include <cstddef>
#include <cstdint>
#include <map>
#include <memory>
#include <string>
#include <vector>

namespace llvm {
class LLVMContext;
class Module;
class Type;
} // namespace llvm

namespace bucle::runtime {

// BUCLE/RUNTIME-1: one runtime state per program.
//
// A program is lowered module by module - the main module plus one module per
// used unit - and each module declares the runtime functions it calls without
// defining any of them. This component collects the union of those declarations
// and materializes them exactly once, into a dedicated module the program links
// (`program_runtime.obj`) or executes alongside its own modules under the JIT.
//
// A standalone emission (`bucle compile --emit ll|bc|obj` on one non-unit file)
// is not a program build and keeps materializing into its own module, so it
// stays independently linkable and remains the ground truth the runtime ABI
// audit harvests.

// A context-independent description of an LLVM type.
//
// Program modules are lowered, emitted, and destroyed one at a time, each owning
// its own LLVMContext, so an `llvm::Type*` collected from one of them dangles
// long before the runtime module is built. Requirements are therefore recorded
// structurally here and rebuilt in the runtime module's own context.
struct TypeDesc {
  enum class Kind : std::uint8_t {
    Void, Integer, Half, BFloat, Float, Double, X86FP80, FP128, PPCFP128,
    Pointer, Struct, Array, FixedVector, ScalableVector, Function, Unsupported
  };

  Kind kind = Kind::Unsupported;
  unsigned width = 0;              // Integer bit width; Pointer address space
  std::uint64_t count = 0;         // Array / vector element count
  bool varArg = false;             // Function
  bool packed = false;             // Struct
  bool literal = true;             // Struct: literal (structural) vs named
  std::string name;                // Struct: identifier of a named struct
  std::vector<TypeDesc> elements;  // Struct fields; element type; return + params
};

// Describe `type` structurally. A named struct reached again while it is still
// being described is emitted as a body-less reference, so a self-referential
// type terminates rather than recursing forever.
TypeDesc describeType(const llvm::Type& type);

// Rebuild a described type in `context`. Returns null when the description
// records a type this component does not reproduce (Kind::Unsupported), which
// the caller treats as "skip this symbol" rather than as a failure.
llvm::Type* materializeType(const TypeDesc& desc, llvm::LLVMContext& context);

// The union of the function symbols a program's modules declare but do not
// define. Populated once per module, before that module is emitted.
class ProgramRuntimeRequirements {
public:
  // Record every undefined, non-intrinsic function declaration in `module`.
  //
  // No attempt is made to tell a runtime symbol from a CRT symbol or from a
  // user function defined in a sibling module: a seeded declaration that no
  // materializer fills stays a declaration, is unreferenced in the runtime
  // module, and is dropped before emission. Classifying here would instead make
  // the runtime module depend on the ABI descriptions being exhaustive.
  void collectFrom(const llvm::Module& module);

  // Merge a requirement restored from an immutable compiler cache entry, or a
  // complete set collected while compiling one dependency. First description
  // wins, matching collectFrom's cross-module ABI policy.
  void add(std::string name, TypeDesc type);
  void mergeFrom(const ProgramRuntimeRequirements& other);

  bool empty() const { return functions_.empty(); }
  std::size_t size() const { return functions_.size(); }

  const std::map<std::string, TypeDesc>& functions() const { return functions_; }

private:
  std::map<std::string, TypeDesc> functions_;
};

// Build the program's single runtime module.
//
// The collected requirements are declared into a fresh module and the existing
// materializers are run over it unchanged: they already work by filling
// declared-but-empty functions, so seeding a module with the union of the
// program's declarations is the same operation each module performed for itself
// before. A body a materializer gave local linkage is then promoted, because a
// definition that the program's other modules must bind to can no longer be
// private to the module that holds it.
std::unique_ptr<llvm::Module> buildProgramRuntimeModule(
    llvm::LLVMContext& context,
    const ProgramRuntimeRequirements& requirements,
    const std::string& dataLayout);

// True when the built runtime module carries anything worth emitting. A program
// that calls no runtime function at all produces an empty module, which is
// skipped rather than linked.
bool runtimeModuleHasDefinitions(const llvm::Module& module);

} // namespace bucle::runtime

#endif // BUCLE_COMPILER_BACKEND_RUNTIME_RUNTIME_MODULE_HPP
