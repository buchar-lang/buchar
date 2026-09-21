// =============================================
// File: include\bucle\compiler\backend\runtime\runtime_fragment.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_COMPILER_BACKEND_RUNTIME_RUNTIME_FRAGMENT_HPP
#define BUCLE_COMPILER_BACKEND_RUNTIME_RUNTIME_FRAGMENT_HPP

#include <cstddef>
#include <set>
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

// BUCLE/RUNTIME-4: release the linkage exemption the fragment link had to hold.
//
// A symbol one fragment defines and another references must keep external
// linkage *while fragments are being linked*, because internal linkage does not
// participate in linking and the two fragments can arrive in either order. Once
// every fragment that is going to be linked has been, that reason is spent: an
// inter-fragment symbol nothing in the module references, and that the module
// did not itself declare, is exactly the unused cluster member internalization
// is meant to catch, and leaving it external would put the five ARC adapters
// into every program whether or not it has a string.
//
// `preDeclared` is the module's own declaration set from before any
// materialization - what the program actually asked the runtime for.
void releaseRuntimeFragmentLinkageExemption(
    llvm::Module& module, const std::set<std::string>& preDeclared);

// One fragment's undefined external symbols - everything it references and does
// not define.
struct RuntimeFragmentExternals {
  std::string fragment;
  std::vector<std::string> undefined;   // referenced, not defined, not intrinsic
  std::vector<std::string> missing;     // declared in `provides`, absent from bitcode
};

// Every fragment's undefined externals, and the union of them split by who
// answers each one.
//
// The split is the whole point. An external is not automatically the host's
// problem: BUCLE/RUNTIME-3A's PASCALLI string fragment calls bucle_arc_alloc and
// three siblings, which no fragment provides and the process certainly does not
// export - they are filled by the IRBuilder ARC definers into the same runtime
// module the fragment was linked into. Only what materializeBuiltinRuntime
// cannot answer is a demand on the host, and only that has to resolve under the
// JIT.
struct RuntimeFragmentSurface {
  std::vector<RuntimeFragmentExternals> fragments;
  std::vector<std::string> runtimeSupplied;  // materializeBuiltinRuntime fills it
  std::vector<std::string> hostSupplied;     // the process must export it
};

// Parse every registered fragment, report what each leaves undefined, and
// partition the union by asking the real mechanism rather than a maintained
// list: the externals are declared into a probe module, materializeBuiltinRuntime
// runs over it, and whatever acquired a body is runtime-supplied. Returns false
// and fills `error` when a fragment's embedded bitcode does not parse, which is
// a build defect rather than a program error.
bool collectRuntimeFragmentSurface(RuntimeFragmentSurface& out,
                                   std::string& error);

} // namespace bucle::runtime

#endif // BUCLE_COMPILER_BACKEND_RUNTIME_RUNTIME_FRAGMENT_HPP
