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

  // BUCLE/NETWORKING, DG-NET-C. Host libraries a program must link because it
  // selected this fragment - `ws2_32` for the socket fragment, and nothing at
  // all for every other one.
  //
  // Empty for ten of the eleven fragments, and that is the point rather than an
  // accident. Every platform entry point the runtime reached before this phase
  // was a kernel32 export, and kernel32 is already in the target sysroot's
  // defaultLibs and already mapped into every Windows process, so the loader
  // and the clocks needed neither a link-recipe line nor a jit.cpp line. ws2_32
  // is in neither position, so the requirement has to travel with the fragment
  // that has it.
  //
  // It is declared here rather than added to the sysroot manifest's defaultLibs
  // because DG-RT-B's rule is that a program links the smallest set of runtime
  // definitions it needs, and a link line is part of what a program links. A
  // numerical program that never opens a socket should not name Winsock, and
  // "which host libraries does this program require" should stay a question the
  // program's own contents answer.
  std::vector<std::string> requiresLibraries;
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

// BUCLE/NETWORKING, DG-NET-C: the host libraries `module` requires because of
// the fragments that were linked into it, sorted and without duplicates.
//
// Asked of the module's own contents rather than recorded during the link, for
// the reason fragmentAlreadyLinked gives: a fragment is linked whole, so every
// symbol it provides carrying a body IS the record, and a record kept beside
// the module is one more thing that can disagree with it. It is therefore
// correct to call at any point after materialization and before the module's
// symbols are optimized away, which is where finalize_program_runtime calls it.
//
// Empty for every program that selected no fragment with a requirement, which
// today is every program that does not open a socket.
std::vector<std::string> runtimeModuleRequiredLibraries(const llvm::Module& module);

// BUCLE/RUNTIME-4: release the linkage exemption the fragment link had to hold.
//
// A symbol one fragment defines and another references must keep external
// linkage *while fragments are being linked*, because internal linkage does not
// participate in linking and the two fragments can arrive in either order. Once
// every fragment that is going to be linked has been, that reason is spent: an
// inter-fragment symbol that no externally visible definition in the module
// reaches, and that the module did not itself declare, is exactly the unused
// cluster member internalization is meant to catch, and leaving it external
// would put the five ARC adapters into every program whether or not it has a
// string. A caller that is itself unreachable does not count (BUCLE/RUNTIME-17).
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
  // BUCLE/NETWORKING. This fragment's own `requiresLibraries`, echoed so the
  // audit can compare the registry's claims against what the query below
  // actually returns for a module that linked them all.
  std::vector<std::string> requiresLibraries;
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

  // BUCLE/NETWORKING, DG-NET-C. What `runtimeModuleRequiredLibraries` returns
  // for the probe module below - a module that, by construction, has linked
  // every registered fragment.
  //
  // This is the query's only positive exercise anywhere. A compiled program
  // reaches it through finalize_program_runtime, but no program in the corpus
  // selects a fragment with a library requirement, so every real compile gets
  // an empty answer and would pass whatever the query did. Here the answer must
  // equal the union of the registry's own claims, which a query that lost the
  // linkage test, the deduplication or the field itself cannot produce.
  std::vector<std::string> requiredLibraries;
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
