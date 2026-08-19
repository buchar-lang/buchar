// =============================================
// File: include\bucle\compiler\backend\runtime\runtime_fragment.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_COMPILER_BACKEND_RUNTIME_RUNTIME_FRAGMENT_HPP
#define BUCLE_COMPILER_BACKEND_RUNTIME_RUNTIME_FRAGMENT_HPP

#include <cstddef>
#include <string>
#include <vector>

namespace llvm { class Module; }

namespace bucle::runtime {

// BUCLE/RUNTIME-2: the fragment mechanism.
//
// A runtime fragment is one C translation unit compiled to LLVM bitcode by the
// build (see bucle_add_runtime_fragment in CMakeLists.txt), embedded in the
// compiler as a byte array, and declared here together with the ABI symbols it
// provides. Adding a runtime domain becomes writing a function rather than
// extending an IRBuilder dependency graph, and nothing extra ships: the bitcode
// travels inside the compiler executable, so `bucle run` and `bucle compile`
// obtain the definitions the same way.
//
// The declared symbol set is what makes selection possible. A fragment is linked
// only into a module that has actually declared one of its symbols, which is
// DG-RT-B's "a program links the smallest set of runtime definitions it needs"
// at fragment granularity; everything the fragment brings that the module did
// not ask for is internalized, so ordinary global DCE takes it.
struct RuntimeFragment {
  std::string name;                     // registry key, also the bitcode's id
  const unsigned char* bitcode = nullptr;
  std::size_t bitcodeSize = 0;
  std::vector<std::string> provides;    // ABI symbols this fragment defines
};

// Register a fragment. Called once at composition time by the owning language's
// runtime registration function, next to registerLanguageRuntime, so a fragment
// stays a language-tree concern while the mechanism stays here (LA1/LA4).
void registerRuntimeFragment(RuntimeFragment fragment);

// Every registered fragment, in registration order.
std::vector<RuntimeFragment> runtimeFragments();

// Link into `module` every fragment that provides a symbol the module declares
// but does not define, and return true when at least one was linked.
//
// Called from materializeBuiltinRuntime, so both consumers reach it by the same
// path: the program's single runtime module, whose declarations are the union
// RUNTIME-1 collected, and a standalone non-unit emission, whose declarations
// are its own. A provided symbol the module did not ask for is internalized
// rather than dropped here, because at -O 0 the emitted symbol set is the
// runtime ABI audit's ground truth and the optimizer already removes what is
// unreachable.
bool linkRequiredRuntimeFragments(llvm::Module& module);

// One fragment's undefined external symbols - what it expects the host to
// supply, which on the JIT path is the process itself.
struct RuntimeFragmentExternals {
  std::string fragment;
  std::vector<std::string> undefined;   // referenced, not defined, not intrinsic
  std::vector<std::string> missing;     // declared in `provides`, absent from bitcode
};

// Parse every registered fragment and report what it leaves undefined. Returns
// false and fills `error` when a fragment's embedded bitcode does not parse,
// which is a build defect rather than a program error.
bool collectRuntimeFragmentExternals(std::vector<RuntimeFragmentExternals>& out,
                                     std::string& error);

} // namespace bucle::runtime

#endif // BUCLE_COMPILER_BACKEND_RUNTIME_RUNTIME_FRAGMENT_HPP
