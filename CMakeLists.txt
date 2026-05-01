cmake_minimum_required(VERSION 3.20)

project(buchar
  VERSION 0.1.0
  DESCRIPTION "Buchar: lexer/syntax/AST core, examples, and CLI tools"
  LANGUAGES CXX)

set(CMAKE_VERBOSE_MAKEFILE ON)

# =============================
# LLVM (required for lowering/emit)
# =============================
# Disable DIA on MSVC (parity with Kaleidoscope example)
set(LLVM_USE_DIA_SDK OFF CACHE BOOL "" FORCE)

# Find installed LLVM (looks for <prefix>/lib/cmake/llvm/LLVMConfig.cmake)
find_package(LLVM REQUIRED CONFIG)
find_package(LLD  REQUIRED CONFIG)

# Pull in LLVM headers & compile definitions
include_directories(${LLVM_INCLUDE_DIRS})
add_definitions(${LLVM_DEFINITIONS})

# Map LLVM components to library names we need now (extend later as pipeline grows)
# Core = IR, Verifier; Support = raw_ostream, etc.; native for convenience.
llvm_map_components_to_libnames(llvm_libs_bucle
  Core
  Support
  native
  MC
  TargetParser
)

# =============================
# Options
# =============================
option(BUCLE_BUILD_EXAMPLES           "Build example executables" ON)
option(BUCLE_BUILD_TOOLS              "Build CLI tools (bucle)" ON)
option(BUCLE_BUILD_CUT_TOOLS          "Build per-language cut CLI tools" ON)

option(BUCLE_SILENCE_WARNINGS         "Disable all compiler warnings" ON)
option(BUCLE_WARNINGS_AS_ERRORS       "Treat warnings as errors" OFF)

option(BUCLE_CLI_LEX                  "Enable 'lex' command (in bucle)"   ON)
option(BUCLE_CLI_GEN                  "Enable 'gen' command (in bucle)"   ON)
option(BUCLE_CLI_PARSE                "Enable 'parse' command (in bucle)" ON)
option(BUCLE_CLI_SUBMIT               "Enable 'submit' command (in bucle)" ON)
# option(BUCLE_CLI_COMPILE              "Enable 'compile' command (in bucle)" ON)

# --- Language selection (B2) ---
# Semicolon-separated list of enabled languages (folder names under /languages and /out/generated/languages)
set(BUCLE_ENABLED_LANGS "buchar;pascalli" CACHE STRING "Languages to enable (e.g. \"buchar;pascalli\")")

# Per-language source mode: Dev | Stable | Off  (A1/A2/A3, A4: no Auto)
# A cache entry is created for each language listed in BUCLE_ENABLED_LANGS.
foreach(_L IN LISTS BUCLE_ENABLED_LANGS)
  string(TOUPPER "${_L}" _LU)
  set(_VAR "BUCLE_LANG_${_LU}_SOURCE")
  if(NOT DEFINED ${_VAR})
    set(${_VAR} "Dev" CACHE STRING "${_L} language source: Dev|Stable|Off")
  endif()
  set_property(CACHE ${_VAR} PROPERTY STRINGS Dev Stable Off)

  set(_AST_VAR "BUCLE_LANG_${_LU}_AST_SOURCE")
  if(NOT DEFINED ${_AST_VAR})
    set(${_AST_VAR} "Stable" CACHE STRING "${_L} AST source: Dev|Stable")
  endif()
  set_property(CACHE ${_AST_VAR} PROPERTY STRINGS Dev Stable)

  set(_SEM_VAR "BUCLE_LANG_${_LU}_SEM_SOURCE")
  if(NOT DEFINED ${_SEM_VAR})
    set(${_SEM_VAR} "Stable" CACHE STRING "${_L} SEM source: Dev|Stable")
  endif()
  set_property(CACHE ${_SEM_VAR} PROPERTY STRINGS Dev Stable)
endforeach()

# =============================
# Basics
# =============================
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Output dirs
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin/$<CONFIG>")
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/lib/$<CONFIG>")
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/lib/$<CONFIG>")

# Paths
set(BUCLE_ROOT         ${CMAKE_CURRENT_SOURCE_DIR})
set(BUCLE_INCLUDE_DIR  ${BUCLE_ROOT}/include)
set(BUCLE_SRC_DIR      ${BUCLE_ROOT}/src)
set(BUCLE_LANG_DIR     ${BUCLE_ROOT}/languages)
set(BUCLE_THIRD_PARTY  ${BUCLE_ROOT}/third_party)
set(BUCLE_OUT_GEN      ${BUCLE_ROOT}/out/generated) # generators write here

set_property(GLOBAL PROPERTY USE_FOLDERS ON)

# =============================
# Warnings / flags
# =============================
if(BUCLE_SILENCE_WARNINGS)
  if(MSVC)
    add_compile_options(/W0 /EHsc /Zc:__cplusplus /bigobj /utf-8 /permissive- /showIncludes)
  else()
    add_compile_options(-w -fexceptions)
  endif()
else()
  if(MSVC)
    add_compile_options(/permissive- /W4 /EHsc /Zc:__cplusplus /bigobj /utf-8)
    if(BUCLE_WARNINGS_AS_ERRORS)
      add_compile_options(/WX)
    endif()
  else()
    add_compile_options(-Wall -Wextra -Wpedantic -fexceptions)
    if(BUCLE_WARNINGS_AS_ERRORS)
      add_compile_options(-Werror)
    endif()
  endif()
endif()

add_compile_definitions(
  NOMINMAX
  _CRT_SECURE_NO_WARNINGS
)

# =============================
# Third-party: cxxopts (header-only)
# =============================
add_library(cxxopts INTERFACE)
target_include_directories(cxxopts INTERFACE
  ${BUCLE_THIRD_PARTY}/cxxopts
)

# =============================
# Core libraries (no generated code!)
# =============================

# ---- ast_core ----
add_library(ast_core STATIC
  ${BUCLE_SRC_DIR}/core/ast/ast_kernel.cpp
  ${BUCLE_SRC_DIR}/core/ast/ast_node_factory.cpp
  ${BUCLE_SRC_DIR}/core/ast/ast_node_print.cpp
  ${BUCLE_SRC_DIR}/core/ast/ast_computer.cpp
)
target_include_directories(ast_core PUBLIC ${BUCLE_INCLUDE_DIR})
add_library(bucle::ast_core ALIAS ast_core)

# ---- ast_engine (assembler+computer) ----
add_library(ast_engine STATIC
  ${BUCLE_SRC_DIR}/core/ast/ast_assembler_ir.cpp
  ${BUCLE_SRC_DIR}/core/ast/ast_assembler_compiler.cpp
  ${BUCLE_SRC_DIR}/core/ast/ast_assembler_exec.cpp
)
target_include_directories(ast_engine PUBLIC ${BUCLE_INCLUDE_DIR})
target_link_libraries(ast_engine PUBLIC bucle::ast_core)
add_library(bucle::ast_engine ALIAS ast_engine)

# ---- lexer ----
add_library(lexer STATIC
  ${BUCLE_SRC_DIR}/core/lexer/lexer_config.cpp
  ${BUCLE_SRC_DIR}/core/lexer/lexer_engine.cpp
  ${BUCLE_SRC_DIR}/core/lexer/lexer_kernel.cpp
  ${BUCLE_SRC_DIR}/core/lexer/lexer_source_stack.cpp
  ${BUCLE_SRC_DIR}/core/lexer/lexer_specs_print.cpp
  ${BUCLE_SRC_DIR}/core/lexer/token_names.cpp
  ${BUCLE_SRC_DIR}/core/lexer/token_print.cpp
)
target_include_directories(lexer PUBLIC ${BUCLE_INCLUDE_DIR})
add_library(bucle::lexer ALIAS lexer)

# ---- syntax ----
add_library(syntax STATIC
  ${BUCLE_SRC_DIR}/core/syntax/syntax_kernel.cpp
  ${BUCLE_SRC_DIR}/core/syntax/syntax_parser.cpp
  ${BUCLE_SRC_DIR}/core/syntax/syntax_specs.cpp
  ${BUCLE_SRC_DIR}/core/syntax/terminal_catalog.cpp
  ${BUCLE_SRC_DIR}/core/syntax/catalog_to_lexerspec.cpp
  ${BUCLE_SRC_DIR}/core/syntax/lexerspec_export.cpp
)
target_include_directories(syntax PUBLIC ${BUCLE_INCLUDE_DIR})
add_library(bucle::syntax ALIAS syntax)

# ---- cppgen (generators) ----
add_library(bucle_cppgen STATIC
  ${BUCLE_SRC_DIR}/core/cppgen/emit_lower_package.cpp
  ${BUCLE_SRC_DIR}/core/cppgen/emit_ast_nodes.cpp
  ${BUCLE_SRC_DIR}/core/cppgen/emit_lexer_spec.cpp
  ${BUCLE_SRC_DIR}/core/cppgen/emit_code_parser.cpp
  ${BUCLE_SRC_DIR}/core/cppgen/emit_parser_rules.cpp
  ${BUCLE_SRC_DIR}/core/cppgen/emit_sem_passes.cpp
  ${BUCLE_SRC_DIR}/core/cppgen/first_sets.cpp
  ${BUCLE_SRC_DIR}/core/cppgen/parser_ir.cpp
  ${BUCLE_SRC_DIR}/core/cppgen/parser_ir_dump.cpp
  ${BUCLE_SRC_DIR}/core/cppgen/lookahead.cpp
)
target_include_directories(bucle_cppgen PUBLIC ${BUCLE_INCLUDE_DIR})
target_include_directories(bucle_cppgen PUBLIC ${PROJECT_SOURCE_DIR}/third_party)
target_link_libraries(bucle_cppgen PUBLIC bucle::lexer bucle::syntax bucle_utils bucle_lower)

# ---- parser (dynamic CodeParser runtime) ----
add_library(parser STATIC
  ${BUCLE_SRC_DIR}/core/parser/code_parser.cpp
)
target_include_directories(parser PUBLIC ${BUCLE_INCLUDE_DIR})
target_link_libraries(parser PUBLIC bucle::lexer bucle::syntax bucle::ast_engine)
add_library(bucle::parser ALIAS parser)

# ---- core registry ----
add_library(bucle_lang_registry
  src/core/lang/provider_registry.cpp
  src/core/lang/language_init.cpp
  src/core/lang/provider.cpp
)
target_include_directories(bucle_lang_registry PUBLIC include)
target_link_libraries(bucle_lang_registry PUBLIC bucle_utils)

# ---- util wrappers (ini/json) ----
add_library(bucle_ini_wrapper STATIC
  ${BUCLE_SRC_DIR}/util/ini_wrapper.cpp
)
target_include_directories(bucle_ini_wrapper PUBLIC ${BUCLE_INCLUDE_DIR})

add_library(bucle_utils STATIC
  ${BUCLE_SRC_DIR}/util/json_wrapper.cpp
  ${BUCLE_SRC_DIR}/util/manifest_utils.cpp
  ${BUCLE_SRC_DIR}/util/fs_utils.cpp
)
target_include_directories(bucle_utils PUBLIC
  ${PROJECT_SOURCE_DIR}/include
  ${PROJECT_SOURCE_DIR}/third_party     # for <nlohmann/json.hpp>
)

# ---- lexer ini I/O ----
add_library(bucle_lexer_ini STATIC
  ${BUCLE_SRC_DIR}/core/lexer/lexer_specs_ini.cpp
)
target_include_directories(bucle_lexer_ini PUBLIC ${BUCLE_INCLUDE_DIR})
target_link_libraries(bucle_lexer_ini PUBLIC bucle_ini_wrapper)

# ---- shared CLI engines ----
add_library(bucle_cli_cmd_engines
  src/cli/cmd/lex_engine.cpp
  src/cli/cmd/parse_engine.cpp
  src/cli/cmd/compile_engine.cpp
)
target_include_directories(bucle_cli_cmd_engines PUBLIC ${BUCLE_INCLUDE_DIR})
target_link_libraries(bucle_cli_cmd_engines
  PUBLIC
    bucle_lang_registry
    bucle_utils
    bucle::lexer
    bucle::syntax
    bucle::parser       # for dynamic path
    bucle::ast_core
    bucle::ast_engine
    bucle_passes
    bucle_bir
    bucle_lowering
    bucle_runtime
    bucle_llvmutil
)

# ---- lowering JSON contract engine ----
add_library(bucle_lower STATIC
  ${BUCLE_SRC_DIR}/lower/package.cpp
  ${BUCLE_SRC_DIR}/lower/validator.cpp
  ${BUCLE_SRC_DIR}/lower/execution.cpp
  ${BUCLE_SRC_DIR}/lower/interpreter.cpp
)
target_include_directories(bucle_lower PUBLIC ${BUCLE_INCLUDE_DIR})
target_include_directories(bucle_lower PUBLIC ${PROJECT_SOURCE_DIR}/third_party)
target_link_libraries(bucle_lower PUBLIC bucle::ast_core)
add_library(bucle::lower ALIAS bucle_lower)

# ---- semantic analysis core ----
add_library(bucle_sem STATIC
  ${BUCLE_SRC_DIR}/sem/context.cpp
  ${BUCLE_SRC_DIR}/sem/execution.cpp
  ${BUCLE_SRC_DIR}/sem/helpers.cpp
  ${BUCLE_SRC_DIR}/sem/hook_registry.cpp
  ${BUCLE_SRC_DIR}/sem/interpreter.cpp
  ${BUCLE_SRC_DIR}/sem/names.cpp
  ${BUCLE_SRC_DIR}/sem/package.cpp
  ${BUCLE_SRC_DIR}/sem/printer.cpp
  ${BUCLE_SRC_DIR}/sem/validator.cpp
)
target_include_directories(bucle_sem PUBLIC ${BUCLE_INCLUDE_DIR})
target_include_directories(bucle_sem PUBLIC ${PROJECT_SOURCE_DIR}/third_party)
target_link_libraries(bucle_sem PUBLIC bucle::ast_core)
add_library(bucle::sem ALIAS bucle_sem)

# ---- runtime helpers ----
add_library(bucle_runtime STATIC
  ${BUCLE_SRC_DIR}/runtime/llvm_runtime.cpp
)
target_include_directories(bucle_runtime PUBLIC ${BUCLE_INCLUDE_DIR} ${LLVM_INCLUDE_DIRS})
target_link_libraries(bucle_runtime PUBLIC ${llvm_libs_bucle})

# ---- passes (AST/BIR) ----
add_library(bucle_passes STATIC
  ${BUCLE_SRC_DIR}/passes/pass_manager.cpp
  ${BUCLE_SRC_DIR}/passes/pass_plan.cpp
  ${BUCLE_SRC_DIR}/passes/registry.cpp
  ${BUCLE_SRC_DIR}/passes/basic_ast_passes.cpp
  # headers are in include/, no need to list
)
target_include_directories(bucle_passes PUBLIC ${BUCLE_INCLUDE_DIR})
target_link_libraries(bucle_passes PUBLIC bucle::ast_core bucle_sem)

# ---- BIR core ----
add_library(bucle_bir STATIC
  ${BUCLE_SRC_DIR}/bir/builder.cpp
  ${BUCLE_SRC_DIR}/bir/verifier.cpp
  ${BUCLE_SRC_DIR}/bir/printer.cpp
)
target_include_directories(bucle_bir PUBLIC ${BUCLE_INCLUDE_DIR})

# ---- lowering ----
add_library(bucle_lowering STATIC
  ${BUCLE_SRC_DIR}/lowering/ast_to_bir.cpp
  ${BUCLE_SRC_DIR}/lowering/bir_to_llvm.cpp
)
target_include_directories(bucle_lowering PUBLIC ${BUCLE_INCLUDE_DIR} ${LLVM_INCLUDE_DIRS})
target_link_libraries(bucle_lowering
  PUBLIC
    bucle_bir
    bucle_lower
    bucle_sem
    bucle_passes
    bucle::ast_core
    bucle::ast_engine
    bucle::parser
    ${llvm_libs_bucle}
)

# ---- LLVM pipeline / emit ----
add_library(bucle_llvmutil STATIC
  ${BUCLE_SRC_DIR}/llvm/pipeline.cpp
)
target_include_directories(bucle_llvmutil PUBLIC ${BUCLE_INCLUDE_DIR} ${LLVM_INCLUDE_DIRS})
# Needed by <lld/Common/Driver.h> usage in pipeline.cpp
target_compile_definitions(bucle_llvmutil PRIVATE LLD_HAS_DRIVERS)
target_link_libraries(bucle_llvmutil PUBLIC 
  ${llvm_libs_bucle} 
  lldCommon 
  lldCOFF
)


# =============================
# Language frontends (A1/A2/A3, B2)
# =============================

# This function wires one language frontend according to its mode (Dev|Stable|Off).
# It also exports a few variables for use by the per-language "cut" CLI builder.
set(BUCLE_FRONTENDS_BUILT "")

function(bucle_add_language_frontend L)
  string(TOUPPER "${L}" LU)
  # Read per-language mode from cache
  set(_MODE "${BUCLE_LANG_${LU}_SOURCE}")
  set(_AST_MODE "${BUCLE_LANG_${LU}_AST_SOURCE}")
  set(_SEM_MODE "${BUCLE_LANG_${LU}_SEM_SOURCE}")
  set(_LOWER_MODE "${BUCLE_LANG_${LU}_LOWER_SOURCE}")
  if(_LOWER_MODE STREQUAL "")
    set(_LOWER_MODE "Stable")
  endif()

  set(_DEV_ROOT    "${BUCLE_OUT_GEN}/languages/${L}")
  set(_STABLE_ROOT "${BUCLE_LANG_DIR}/${L}")

  set(_AST_ROOT "${_STABLE_ROOT}")
  if(_AST_MODE STREQUAL "Dev")
    set(_AST_ROOT "${_DEV_ROOT}")
  elseif(NOT _AST_MODE STREQUAL "Stable")
    message(FATAL_ERROR "Language '${L}': invalid AST source mode '${_AST_MODE}'. Use Dev|Stable.")
  endif()

  set(_SEM_ROOT "${_STABLE_ROOT}")
  if(_SEM_MODE STREQUAL "Dev")
    set(_SEM_ROOT "${_DEV_ROOT}")
  elseif(NOT _SEM_MODE STREQUAL "Stable")
    message(FATAL_ERROR "Language '${L}': invalid SEM source mode '${_SEM_MODE}'. Use Dev|Stable.")
  endif()

  file(GLOB_RECURSE _LANG_AST_SRCS      "${_AST_ROOT}/ast/src/*.cpp")
  set(_PROVIDER "${_STABLE_ROOT}/interface/src/provider_hardcoded.cpp")
  set(_PROVIDER_SRC "")
  if(EXISTS "${_PROVIDER}")
    set(_PROVIDER_SRC "${_PROVIDER}")
  endif()

  set(_PARSER_SRCS "")
  set(_LEXER_SRCS  "")
  set(_PARSER_INC  "")
  set(_LEXER_INC   "")

  if(_MODE STREQUAL "Dev")
    file(GLOB_RECURSE _PARSER_SRCS "${_DEV_ROOT}/parser/src/*.cpp")
    file(GLOB_RECURSE _LEXER_SRCS  "${_DEV_ROOT}/lexer/src/*.cpp")
    set(_PARSER_INC "${_DEV_ROOT}/parser/include")
    set(_LEXER_INC  "${_DEV_ROOT}/lexer/include")
  elseif(_MODE STREQUAL "Stable")
    file(GLOB_RECURSE _PARSER_SRCS "${_STABLE_ROOT}/parser/src/*.cpp")
    file(GLOB_RECURSE _LEXER_SRCS  "${_STABLE_ROOT}/lexer/src/*.cpp")
    set(_PARSER_INC "${_STABLE_ROOT}/parser/include")
    set(_LEXER_INC  "${_STABLE_ROOT}/lexer/include")
  elseif(_MODE STREQUAL "Off")
    message(STATUS "Language '${L}': Off — skipping hardcoded frontend.")
    return()
  else()
    message(FATAL_ERROR "Language '${L}': invalid source mode '${_MODE}'. Use Dev|Stable|Off.")
  endif()

  if(NOT _PARSER_SRCS OR NOT _LEXER_SRCS)
    message(WARNING "Language '${L}' in mode ${_MODE}: missing parser/lexer sources. Skipping.")
    return()
  endif()

  if(NOT _LANG_AST_SRCS)
    message(WARNING "Language '${L}' with AST mode ${_AST_MODE}: missing AST sources. Skipping.")
    return()
  endif()

  add_library(bucle_lang_${L} STATIC
    ${_PROVIDER_SRC}
    ${_LANG_AST_SRCS}
    ${_PARSER_SRCS}
    ${_LEXER_SRCS}
  )
  add_library(bucle::lang_${L} ALIAS bucle_lang_${L})

  target_include_directories(bucle_lang_${L} PUBLIC
    ${BUCLE_INCLUDE_DIR}
    ${_AST_ROOT}/ast/include
    ${_STABLE_ROOT}/ast/include
    ${_STABLE_ROOT}/interface/include
    ${_STABLE_ROOT}/lowering/include
    ${_PARSER_INC}
    ${_LEXER_INC}
    ${PROJECT_SOURCE_DIR}/third_party     # for <nlohmann/json.hpp> if any lang TU needs it
  )

  target_link_libraries(bucle_lang_${L}
    PUBLIC bucle::lexer bucle::ast_core bucle::ast_engine
  )
  target_compile_features(bucle_lang_${L} PUBLIC cxx_std_17)
  target_compile_definitions(bucle_lang_${L} PRIVATE
    $<$<STREQUAL:${_MODE},Dev>:BUCLE_LANG_${LU}_SOURCE_DEV=1>
    $<$<STREQUAL:${_MODE},Stable>:BUCLE_LANG_${LU}_SOURCE_STABLE=1>
    $<$<STREQUAL:${_AST_MODE},Dev>:BUCLE_LANG_${LU}_AST_SOURCE_DEV=1>
    $<$<STREQUAL:${_AST_MODE},Stable>:BUCLE_LANG_${LU}_AST_SOURCE_STABLE=1>
  )
  set_target_properties(bucle_lang_${L} PROPERTIES FOLDER "languages/${L}")

  # Export for parent scope (cut tool wiring)
  set(BUCLE_LANG_${LU}_MODE        "${_MODE}"          PARENT_SCOPE)
  set(BUCLE_LANG_${LU}_AST_MODE    "${_AST_MODE}"      PARENT_SCOPE)
  set(BUCLE_LANG_${LU}_SEM_MODE    "${_SEM_MODE}"      PARENT_SCOPE)
  set(BUCLE_LANG_${LU}_LOWER_MODE  "${_LOWER_MODE}"    PARENT_SCOPE)
  set(BUCLE_LANG_${LU}_PARSER_INC  "${_PARSER_INC}"    PARENT_SCOPE)
  set(BUCLE_LANG_${LU}_LEXER_INC   "${_LEXER_INC}"     PARENT_SCOPE)
  set(BUCLE_LANG_${LU}_STABLE_ROOT "${_STABLE_ROOT}"   PARENT_SCOPE)
  set(BUCLE_LANG_${LU}_AST_ROOT    "${_AST_ROOT}"      PARENT_SCOPE)
  set(BUCLE_LANG_${LU}_SEM_ROOT    "${_SEM_ROOT}"      PARENT_SCOPE)

  # Mark as built
  set(BUCLE_FRONTENDS_BUILT "${BUCLE_FRONTENDS_BUILT};${L}" PARENT_SCOPE)
  message(STATUS "Language '${L}' wired from ${_MODE} sources with AST ${_AST_MODE}, SEM ${_SEM_MODE} and LOWER ${_LOWER_MODE}.")
endfunction()

# Build selected languages
foreach(_L IN LISTS BUCLE_ENABLED_LANGS)
  bucle_add_language_frontend("${_L}")
endforeach()

# Helper: any frontend built?
set(_ANY_FRONTEND FALSE)
if(BUCLE_FRONTENDS_BUILT)
  string(LENGTH "${BUCLE_FRONTENDS_BUILT}" _len_tmp)
  if(_len_tmp GREATER 1)
    set(_ANY_FRONTEND TRUE)
  endif()
endif()

# ---- Buchar provider adapter as OBJECTs ----
if(TARGET bucle_lang_buchar)
  add_library(bucle_lang_buchar_provider_adapter OBJECT
    languages/buchar/interface/src/provider_adapter.cpp
  )
  target_include_directories(bucle_lang_buchar_provider_adapter PUBLIC
    ${BUCLE_INCLUDE_DIR}
    ${BUCLE_LANG_DIR}/buchar/interface/include
    ${BUCLE_LANG_BUCHAR_AST_ROOT}/ast/include
    ${BUCLE_LANG_DIR}/buchar/ast/include
    ${BUCLE_LANG_BUCHAR_PARSER_INC}      
    ${BUCLE_LANG_BUCHAR_LEXER_INC}       
    ${PROJECT_SOURCE_DIR}/third_party     
  )
  # No target_link_libraries() needed here; object files don’t link by themselves.
  set_target_properties(bucle_lang_buchar_provider_adapter PROPERTIES
    FOLDER "languages/buchar")
endif()

# ---- Pascalli provider adapter as OBJECTs ----
if(TARGET bucle_lang_pascalli)
  set(_PASCALLI_SEM_SRCS
    languages/pascalli/sem/src/json_hooks.cpp
    ${BUCLE_LANG_PASCALLI_SEM_ROOT}/sem/src/passes.cpp
  )
  if(BUCLE_LANG_PASCALLI_SEM_MODE STREQUAL "Dev")
    list(APPEND _PASCALLI_SEM_SRCS
      ${BUCLE_LANG_PASCALLI_SEM_ROOT}/sem/src/package.cpp
    )
  endif()

  # LOWER_ROOT switches like SEM_ROOT: Stable → languages/pascalli, Dev → out/generated/...
  set(_PASCALLI_LOWER_ROOT "${BUCLE_LANG_DIR}/pascalli")
  if(BUCLE_LANG_PASCALLI_LOWER_MODE STREQUAL "Dev")
    set(_PASCALLI_LOWER_ROOT "${BUCLE_OUT_GEN}/languages/pascalli")
  endif()

  set(_PASCALLI_LOWER_SRCS
    languages/pascalli/lowering/src/context.cpp
    languages/pascalli/lowering/src/bir_lowerer.cpp
    languages/pascalli/lowering/src/lower_hooks.cpp
    languages/pascalli/lowering/src/dynamic_lowerer.cpp
  )
  set(_PASCALLI_LOWER_INCLUDES "")
  # Include generated package.cpp from LOWER_ROOT if it exists (guarded so a
  # fresh clone without prior gen/submit still builds cleanly).
  if(EXISTS "${_PASCALLI_LOWER_ROOT}/lowering/src/package.cpp")
    list(APPEND _PASCALLI_LOWER_SRCS
      "${_PASCALLI_LOWER_ROOT}/lowering/src/package.cpp"
    )
    list(APPEND _PASCALLI_LOWER_INCLUDES
      "${_PASCALLI_LOWER_ROOT}/lowering/include"
    )
  endif()

  add_library(bucle_lang_pascalli_provider_adapter OBJECT
    languages/pascalli/interface/src/provider_adapter.cpp
    languages/pascalli/interface/src/pascalli_control_panel.cpp
    languages/pascalli/interface/src/lowering_entrypoint.cpp
    ${_PASCALLI_SEM_SRCS}
    ${_PASCALLI_LOWER_SRCS}
  )
  target_include_directories(bucle_lang_pascalli_provider_adapter PUBLIC
    ${BUCLE_INCLUDE_DIR}
    ${BUCLE_LANG_DIR}/pascalli/interface/include
    ${BUCLE_LANG_PASCALLI_AST_ROOT}/ast/include
    ${BUCLE_LANG_DIR}/pascalli/ast/include
    ${BUCLE_LANG_PASCALLI_SEM_ROOT}/sem/include
    ${BUCLE_LANG_DIR}/pascalli/sem/include
    ${BUCLE_LANG_DIR}/pascalli/lowering/include
    ${_PASCALLI_LOWER_INCLUDES}
    ${BUCLE_LANG_PASCALLI_PARSER_INC}
    ${BUCLE_LANG_PASCALLI_LEXER_INC}
    ${PROJECT_SOURCE_DIR}/third_party
  )
  # No target_link_libraries() needed here; object files don’t link by themselves.
  set_target_properties(bucle_lang_pascalli_provider_adapter PROPERTIES
    FOLDER "languages/pascalli")
endif()

# =============================
# Per-language "cut" CLIs (B1)
# =============================
function(bucle_add_cut_cli L)
  if(NOT BUCLE_BUILD_CUT_TOOLS)
    return()
  endif()
  if(NOT TARGET bucle_lang_${L})
    message(STATUS "Cut CLI for '${L}' skipped (frontend OFF or missing).")
    return()
  endif()

  string(TOUPPER "${L}" LU)
  set(_STABLE_ROOT "${BUCLE_LANG_DIR}/${L}")

  file(GLOB _CUT_CLI_SRCS "${_STABLE_ROOT}/tools/${L}/cli/*.cpp")
  file(GLOB _CUT_CMD_SRCS "${_STABLE_ROOT}/tools/${L}/commands/*.cpp")

  if(NOT _CUT_CLI_SRCS)
    message(WARNING "Cut CLI for '${L}': no sources found under ${_STABLE_ROOT}/tools/${L}")
    return()
  endif()

  add_executable(${L}
    ${_CUT_CLI_SRCS}
    ${_CUT_CMD_SRCS}
  )
  # Ensure the provider registrar object is linked into this CLI
  if(TARGET bucle_lang_${L}_provider_adapter)
    target_sources(${L} PRIVATE $<TARGET_OBJECTS:bucle_lang_${L}_provider_adapter>)
  endif()  
  target_include_directories(${L} PRIVATE
    ${BUCLE_INCLUDE_DIR}
    ${_STABLE_ROOT}/interface/include
    ${BUCLE_LANG_${LU}_AST_ROOT}/ast/include
    ${_STABLE_ROOT}/ast/include
    ${BUCLE_LANG_${LU}_PARSER_INC}
    ${BUCLE_LANG_${LU}_LEXER_INC}
  )
  # THIS WILL NEED UPDATING IF CUT TOOLS WILL REDUCE THEIR FUNCTIONALITY
  # (e.g. no dynamic lexing, no dynamic parsing, etc.)
  # Link like bucle does: needs CodeParser (parser) and generator helpers too.
  target_link_libraries(${L} PRIVATE
    cxxopts
    bucle::lexer
    bucle::syntax
    bucle::ast_core
    bucle::ast_engine
    bucle::parser        # <-- fixes unresolved CodeParser::* symbols
    bucle_cppgen         # parity with bucle parse command
    bucle::lang_${L}
    bucle_utils
    bucle_lexer_ini      # parity with bucle when using lex presets/INI
    bucle_cli_cmd_engines
    bucle_passes
    bucle_bir
    bucle_lowering
    bucle_llvmutil
    ${llvm_libs_bucle}
  )
  set_target_properties(${L} PROPERTIES FOLDER "tools/${L}")
  message(STATUS "Cut CLI built: '${L}'")
endfunction()

# Build cut tool for Buchar if available now (others will plug in later the same way)
bucle_add_cut_cli("buchar")
bucle_add_cut_cli("pascalli")

# =============================
# Swiss-army CLI: bucle (bucle development kit)
# =============================
if(BUCLE_BUILD_TOOLS)
  # If no language frontends are built (all Off), force bucle to include only 'gen' (A3).
  set(_ENABLE_LEX ${BUCLE_CLI_LEX})
  set(_ENABLE_PARSE ${BUCLE_CLI_PARSE})
  set(_ENABLE_SUBMIT ${BUCLE_CLI_SUBMIT})
  if(NOT _ANY_FRONTEND)
    set(_ENABLE_LEX OFF)
    set(_ENABLE_PARSE OFF)
    set(_ENABLE_SUBMIT OFF)
  endif()

  # Commands as object libs (enabled by options and by presence of a frontend where needed)
  if(_ENABLE_LEX)
    # Current lex command uses Buchar provider headers; only build if Buchar frontend exists
    if(TARGET bucle_lang_buchar)
      add_library(cmd_lex OBJECT
        ${BUCLE_SRC_DIR}/tools/bucle/commands/lex_command.cpp
        ${BUCLE_SRC_DIR}/tools/bucle/commands/lex_command.hpp
      )
      target_compile_definitions(cmd_lex PRIVATE BUCLE_CLI_LEX=1)
      target_include_directories(cmd_lex PRIVATE 
        ${BUCLE_INCLUDE_DIR}
        ${BUCLE_LANG_DIR}/buchar/interface/include
        ${BUCLE_LANG_DIR}/buchar/ast/include
      )
      target_link_libraries(cmd_lex PRIVATE 
        cxxopts 
        bucle::lexer 
        bucle::syntax
        bucle_utils 
      )
    else()
      message(STATUS "bucle: 'lex' command disabled (Buchar frontend not built).")
      set(_ENABLE_LEX OFF)
    endif()
  endif()

  if(BUCLE_CLI_GEN)
    add_library(cmd_gen OBJECT
      ${BUCLE_SRC_DIR}/tools/bucle/commands/gen_command.cpp
      ${BUCLE_SRC_DIR}/tools/bucle/commands/gen_command.hpp
    )
    target_compile_definitions(cmd_gen PRIVATE BUCLE_CLI_GEN=1)
    target_include_directories(cmd_gen PRIVATE ${BUCLE_INCLUDE_DIR})
    target_link_libraries(cmd_gen PRIVATE bucle_utils cxxopts bucle_cppgen bucle::lexer bucle::syntax)
  endif()

  if(_ENABLE_PARSE)
    # Current parse command uses Buchar provider headers; only build if Buchar frontend exists
    if(TARGET bucle_lang_buchar)
      add_library(cmd_parse OBJECT
        ${BUCLE_SRC_DIR}/tools/bucle/commands/parse_command.cpp
        ${BUCLE_SRC_DIR}/tools/bucle/commands/parse_command.hpp
      )
      target_compile_definitions(cmd_parse PRIVATE BUCLE_CLI_PARSE=1)
      target_include_directories(cmd_parse PRIVATE
        ${BUCLE_INCLUDE_DIR}
        ${BUCLE_LANG_DIR}/buchar/interface/include
        ${BUCLE_LANG_DIR}/buchar/ast/include
      )
      target_link_libraries(cmd_parse PRIVATE 
        bucle::lexer 
        bucle::syntax
        parser 
        bucle_cppgen 
        bucle_utils 
        cxxopts 
      )
    else()
      message(STATUS "bucle: 'parse' command disabled (Buchar frontend not built).")
      set(_ENABLE_PARSE OFF)
    endif()
  endif()

  if(_ENABLE_SUBMIT)
    # Current submit command uses Buchar provider headers; only build if Buchar frontend exists
    if(TARGET bucle_lang_buchar)
      add_library(cmd_submit OBJECT
        ${BUCLE_SRC_DIR}/tools/bucle/commands/submit_command.cpp
        ${BUCLE_SRC_DIR}/tools/bucle/commands/submit_command.hpp
      )
      target_compile_definitions(cmd_submit PRIVATE BUCLE_CLI_SUBMIT=1)
      target_include_directories(cmd_submit PRIVATE
        ${BUCLE_INCLUDE_DIR}
        ${BUCLE_LANG_DIR}/buchar/interface/include
        ${BUCLE_LANG_DIR}/buchar/ast/include
      )
      target_link_libraries(cmd_submit PRIVATE 
        bucle::lexer 
        bucle::syntax
        parser 
        bucle_cppgen 
        bucle_utils 
        cxxopts 
      )
    else()
      message(STATUS "bucle: 'submit' command disabled (Buchar frontend not built).")
      set(_ENABLE_SUBMIT OFF)
    endif()
  endif()

  # compile command (always available; uses shared engines)
  add_library(cmd_compile OBJECT
    ${BUCLE_SRC_DIR}/tools/bucle/commands/compile_command.cpp
    ${BUCLE_SRC_DIR}/tools/bucle/commands/compile_command.hpp
  )
  target_include_directories(cmd_compile PRIVATE ${BUCLE_INCLUDE_DIR} ${LLVM_INCLUDE_DIRS})
  target_link_libraries(cmd_compile PRIVATE
    cxxopts
    bucle_cli_cmd_engines
    bucle_passes
    bucle_bir
    bucle_lowering
    bucle_llvmutil
    ${llvm_libs_bucle}
  )


  add_executable(bucle
    ${BUCLE_SRC_DIR}/tools/bucle/cli/main.cpp
    ${BUCLE_SRC_DIR}/tools/bucle/cli/registry.cpp
    $<$<BOOL:${_ENABLE_LEX}>:$<TARGET_OBJECTS:cmd_lex>>
    $<$<BOOL:${BUCLE_CLI_GEN}>:$<TARGET_OBJECTS:cmd_gen>>
    $<$<BOOL:${_ENABLE_PARSE}>:$<TARGET_OBJECTS:cmd_parse>>
    $<$<BOOL:${_ENABLE_SUBMIT}>:$<TARGET_OBJECTS:cmd_submit>>
    $<TARGET_OBJECTS:cmd_compile>
  )
  target_include_directories(bucle PRIVATE ${BUCLE_INCLUDE_DIR})
  # Ensure the provider registrar object is linked into bucle
  if(TARGET bucle_lang_buchar_provider_adapter)
    target_sources(bucle PRIVATE $<TARGET_OBJECTS:bucle_lang_buchar_provider_adapter>)
  endif()
  # Register Pascalli provider in the swiss-army CLI as well
  if(TARGET bucle_lang_pascalli_provider_adapter)
    target_sources(bucle PRIVATE $<TARGET_OBJECTS:bucle_lang_pascalli_provider_adapter>)
  endif()
  target_link_libraries(bucle PRIVATE
    bucle_utils 
    cxxopts
    bucle::lexer 
    bucle::syntax 
    bucle::ast_core 
    bucle::ast_engine
    bucle_cli_cmd_engines
    bucle_passes
    bucle_bir
    bucle_lowering
    bucle_llvmutil
    ${llvm_libs_bucle}
    # Link libs required by OBJECT command sources:
    # - gen command needs bucle_cppgen
    # - parse command needs bucle::parser (and sometimes cppgen helpers)
    $<$<OR:$<BOOL:${BUCLE_CLI_GEN}>,$<BOOL:${_ENABLE_PARSE}>>:bucle_cppgen>
    $<$<BOOL:${_ENABLE_PARSE}>:bucle::parser>
    $<$<BOOL:${_ENABLE_LEX}>:bucle_lexer_ini>
  )
  # Link all built language frontends into bucle
  foreach(_L IN LISTS BUCLE_FRONTENDS_BUILT)
    if(TARGET bucle_lang_${_L})
      target_link_libraries(bucle PRIVATE bucle::lang_${_L})
    endif()
  endforeach()
endif()


# =============================
# Examples (optional)
# =============================
if(BUCLE_BUILD_EXAMPLES)
  function(bucle_example NAME)
    add_executable(${NAME} ${ARGN})
    target_include_directories(${NAME} PRIVATE ${BUCLE_INCLUDE_DIR})
    set_target_properties(${NAME} PROPERTIES FOLDER "examples")
  endfunction()

  # Lexer examples
  bucle_example(example_lexer_text            ${BUCLE_SRC_DIR}/examples/lexer/demo_lexer_text/main.cpp)
  target_link_libraries(example_lexer_text     PRIVATE bucle::lexer)

  bucle_example(example_lexer_syntax          ${BUCLE_SRC_DIR}/examples/lexer/demo_lexer_syntax/main.cpp)
  target_link_libraries(example_lexer_syntax   PRIVATE bucle::lexer bucle::syntax)

  # INI roundtrip
  bucle_example(example_lexer_specs_ini_roundtrip ${BUCLE_SRC_DIR}/examples/ini/01_lexer_specs_ini_roundtrip.cpp)
  target_link_libraries(example_lexer_specs_ini_roundtrip PRIVATE bucle_lexer_ini)
endif()
