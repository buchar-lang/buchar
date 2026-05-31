// =============================================
// File: include/bucle/gen/emit_init_wiring.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CPPGEN_EMIT_INIT_WIRING_HPP
#define BUCLE_CPPGEN_EMIT_INIT_WIRING_HPP

#include <bucle/util/json_wrapper.hpp>

#include <string>
#include <vector>

namespace bucle::cppgen::initgen {

struct InitEmitOptions {
  std::string outRoot;
  std::string acronym;
  std::string language;            // e.g. "pascalli"
  nlohmann::json passAliases;      // map short-alias → className-suffix from manifest init.passAliases
  std::vector<std::string> defaultPlan; // from manifest init.defaultPassPlan
  std::string lexerFunc;           // from manifest generator.lexer.func
  std::string lexerNs;             // from manifest generator.lexer.ns
  std::string parserClass;         // from manifest generator.parser.class
  std::string parserNs;            // from manifest generator.parser.ns
  // scaffold section (manifest.scaffold)
  bool scaffoldEnabled = false;    // emit scaffold stub files (B2-2 through B2-5)
  std::string lowerContextComment; // hint comment for the Hooks struct in context.hpp stub
  // GEN-3: full manifest JSON for cmake and registry wrapper generation
  nlohmann::json manifest;         // the complete manifest.json object (optional; enables manifest-driven cmake)
};

struct InitEmitResult {
  std::vector<std::string> outputs;
};

// Generates all language wiring files into opt.outRoot:
//   interface/src/<lang>_control_panel.cpp
//   interface/src/provider_adapter.cpp
//   interface/src/lowering_entrypoint.cpp
//   cmake/<lang>_init.cmake
// When opt.scaffoldEnabled — submit-safe (--what init):
//   interface/include/bucle/langs/<lang>/interface/provider_adapter.hpp
//   interface/include/bucle/langs/<lang>/interface/lowering_entrypoint.hpp
//   lowering/src/dynamic_lowerer.cpp
//   lowering/src/lower_hooks.cpp
// When opt.scaffoldEnabled — bootstrap-only (--what init-scaffold, new languages only):
//   scaffold/sem/include/bucle/langs/<lang>/sem/json_hooks.hpp
//   scaffold/sem/src/json_hooks.cpp
//   scaffold/lowering/include/bucle/langs/<lang>/lowering/context.hpp
//   scaffold/lowering/include/bucle/langs/<lang>/lowering/visitor_api.hpp
//   scaffold/lowering/include/bucle/langs/<lang>/lowering/default_visitor.hpp
//   scaffold/lowering/include/bucle/langs/<lang>/lowering/bir_lowerer.hpp
//   scaffold/lowering/include/bucle/langs/<lang>/lowering/lower_hook_registry.hpp
//   scaffold/lowering/include/bucle/langs/<lang>/lowering/postorder.hpp
bool emit_init_wiring(const InitEmitOptions& opt,
                      InitEmitResult* result,
                      std::string* err);

} // namespace bucle::cppgen::initgen

#endif // BUCLE_CPPGEN_EMIT_INIT_WIRING_HPP
