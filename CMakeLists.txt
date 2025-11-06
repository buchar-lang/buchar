cmake_minimum_required(VERSION 3.20)

project(buchar
  VERSION 0.1.0
  DESCRIPTION "Buchar: lexer/syntax/AST core, examples, and CLI tools"
  LANGUAGES CXX)

# =============================
# LLVM (required for lowering/emit)
# =============================
# Disable DIA on MSVC (parity with Kaleidoscope example)
set(LLVM_USE_DIA_SDK OFF CACHE BOOL "" FORCE)

# Find installed LLVM (looks for <prefix>/lib/cmake/llvm/LLVMConfig.cmake)
find_package(LLVM REQUIRED CONFIG)

# Pull in LLVM headers & compile definitions
include_directories(${LLVM_INCLUDE_DIRS})
add_definitions(${LLVM_DEFINITIONS})

# Map LLVM components to library names we need now (extend later as pipeline grows)
# Core = IR, Verifier; Support = raw_ostream, etc.; native for convenience.
llvm_map_components_to_libnames(llvm_libs_bucle
  Core
  Support
  native
)

# =============================
# Options
# =============================
option(BUCHAR_BUILD_EXAMPLES           "Build example executables" ON)
option(BUCHAR_BUILD_TOOLS              "Build CLI tools (bucle)" ON)
option(BUCHAR_BUILD_CUT_TOOLS          "Build per-language cut CLI tools" ON)

option(BUCHAR_SILENCE_WARNINGS         "Disable all compiler warnings" ON)
option(BUCHAR_WARNINGS_AS_ERRORS       "Treat warnings as errors" OFF)

option(BUCHAR_CLI_LEX                  "Enable 'lex' command (in bucle)"   ON)
option(BUCHAR_CLI_GEN                  "Enable 'gen' command (in bucle)"   ON)
option(BUCHAR_CLI_PARSE                "Enable 'parse' command (in bucle)" ON)
option(BUCHAR_CLI_SUBMIT               "Enable 'submit' command (in bucle)" ON)
# option(BUCHAR_CLI_COMPILE              "Enable 'compile' command (in bucle)" ON)

# --- Language selection (B2) ---
# Semicolon-separated list of enabled languages (folder names under /languages and /out/generated/languages)
set(BUCHAR_ENABLED_LANGS "buchar;pascalli" CACHE STRING "Languages to enable (e.g. \"buchar;pascalli\")")

# Per-language source mode: Dev | Stable | Off  (A1/A2/A3, A4: no Auto)
# A cache entry is created for each language listed in BUCHAR_ENABLED_LANGS.
foreach(_L IN LISTS BUCHAR_ENABLED_LANGS)
  string(TOUPPER "${_L}" _LU)
  set(_VAR "BUCHAR_LANG_${_LU}_SOURCE")
  if(NOT DEFINED ${_VAR})
    set(${_VAR} "Dev" CACHE STRING "${_L} language source: Dev|Stable|Off")
  endif()
  set_property(CACHE ${_VAR} PROPERTY STRINGS Dev Stable Off)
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
set(BUCHAR_ROOT         ${CMAKE_CURRENT_SOURCE_DIR})
set(BUCHAR_INCLUDE_DIR  ${BUCHAR_ROOT}/include)
set(BUCHAR_SRC_DIR      ${BUCHAR_ROOT}/src)
set(BUCHAR_LANG_DIR     ${BUCHAR_ROOT}/languages)
set(BUCHAR_THIRD_PARTY  ${BUCHAR_ROOT}/third_party)
set(BUCHAR_OUT_GEN      ${BUCHAR_ROOT}/out/generated) # generators write here

set_property(GLOBAL PROPERTY USE_FOLDERS ON)

# =============================
# Warnings / flags
# =============================
if(BUCHAR_SILENCE_WARNINGS)
  if(MSVC)
    add_compile_options(/W0 /EHsc /Zc:__cplusplus /bigobj /utf-8 /permissive-)
  else()
    add_compile_options(-w -fexceptions)
  endif()
else()
  if(MSVC)
    add_compile_options(/permissive- /W4 /EHsc /Zc:__cplusplus /bigobj /utf-8)
    if(BUCHAR_WARNINGS_AS_ERRORS)
      add_compile_options(/WX)
    endif()
  else()
    add_compile_options(-Wall -Wextra -Wpedantic -fexceptions)
    if(BUCHAR_WARNINGS_AS_ERRORS)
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
  ${BUCHAR_THIRD_PARTY}/cxxopts
)

# =============================
# Core libraries (no generated code!)
# =============================

# ---- ast_core ----
add_library(ast_core STATIC
  ${BUCHAR_SRC_DIR}/core/ast/ast_kernel.cpp
  ${BUCHAR_SRC_DIR}/core/ast/ast_node_factory.cpp
  ${BUCHAR_SRC_DIR}/core/ast/ast_node_print.cpp
  ${BUCHAR_SRC_DIR}/core/ast/ast_computer.cpp
)
target_include_directories(ast_core PUBLIC ${BUCHAR_INCLUDE_DIR})
add_library(bucle::ast_core ALIAS ast_core)

# ---- ast_engine (assembler+computer) ----
add_library(ast_engine STATIC
  ${BUCHAR_SRC_DIR}/core/ast/ast_assembler_ir.cpp
  ${BUCHAR_SRC_DIR}/core/ast/ast_assembler_compiler.cpp
  ${BUCHAR_SRC_DIR}/core/ast/ast_assembler_exec.cpp
)
target_include_directories(ast_engine PUBLIC ${BUCHAR_INCLUDE_DIR})
target_link_libraries(ast_engine PUBLIC bucle::ast_core)
add_library(bucle::ast_engine ALIAS ast_engine)

# ---- lexer ----
add_library(lexer STATIC
  ${BUCHAR_SRC_DIR}/core/lexer/lexer_config.cpp
  ${BUCHAR_SRC_DIR}/core/lexer/lexer_engine.cpp
  ${BUCHAR_SRC_DIR}/core/lexer/lexer_kernel.cpp
  ${BUCHAR_SRC_DIR}/core/lexer/lexer_source_stack.cpp
  ${BUCHAR_SRC_DIR}/core/lexer/lexer_specs_print.cpp
  ${BUCHAR_SRC_DIR}/core/lexer/token_names.cpp
  ${BUCHAR_SRC_DIR}/core/lexer/token_print.cpp
)
target_include_directories(lexer PUBLIC ${BUCHAR_INCLUDE_DIR})
add_library(bucle::lexer ALIAS lexer)

# ---- syntax ----
add_library(syntax STATIC
  ${BUCHAR_SRC_DIR}/core/syntax/syntax_kernel.cpp
  ${BUCHAR_SRC_DIR}/core/syntax/syntax_parser.cpp
  ${BUCHAR_SRC_DIR}/core/syntax/syntax_specs.cpp
  ${BUCHAR_SRC_DIR}/core/syntax/terminal_catalog.cpp
  ${BUCHAR_SRC_DIR}/core/syntax/catalog_to_lexerspec.cpp
  ${BUCHAR_SRC_DIR}/core/syntax/lexerspec_export.cpp
)
target_include_directories(syntax PUBLIC ${BUCHAR_INCLUDE_DIR})
add_library(bucle::syntax ALIAS syntax)

# ---- cppgen (generators) ----
add_library(bucle_cppgen STATIC
  ${BUCHAR_SRC_DIR}/core/cppgen/emit_lexer_spec.cpp
  ${BUCHAR_SRC_DIR}/core/cppgen/emit_code_parser.cpp
  ${BUCHAR_SRC_DIR}/core/cppgen/emit_parser_rules.cpp
  ${BUCHAR_SRC_DIR}/core/cppgen/first_sets.cpp
  ${BUCHAR_SRC_DIR}/core/cppgen/parser_ir.cpp
  ${BUCHAR_SRC_DIR}/core/cppgen/parser_ir_dump.cpp
  ${BUCHAR_SRC_DIR}/core/cppgen/lookahead.cpp  
)
target_include_directories(bucle_cppgen PUBLIC ${BUCHAR_INCLUDE_DIR})
target_link_libraries(bucle_cppgen PUBLIC bucle::lexer bucle::syntax)

# ---- parser (dynamic CodeParser runtime) ----
add_library(parser STATIC
  ${BUCHAR_SRC_DIR}/core/parser/code_parser.cpp
)
target_include_directories(parser PUBLIC ${BUCHAR_INCLUDE_DIR})
target_link_libraries(parser PUBLIC bucle::lexer bucle::syntax bucle::ast_engine)
add_library(bucle::parser ALIAS parser)

# ---- core registry ----
add_library(bucle_lang_registry
  src/core/lang/provider_registry.cpp
  src/core/lang/provider.cpp
)
target_include_directories(bucle_lang_registry PUBLIC include)
target_link_libraries(bucle_lang_registry PUBLIC bucle_json_wrapper)

# ---- util wrappers (ini/json) ----
add_library(bucle_ini_wrapper STATIC
  ${BUCHAR_SRC_DIR}/util/ini_wrapper.cpp
)
target_include_directories(bucle_ini_wrapper PUBLIC ${BUCHAR_INCLUDE_DIR})

add_library(bucle_json_wrapper STATIC
  ${BUCHAR_SRC_DIR}/util/json_wrapper.cpp
)
target_include_directories(bucle_json_wrapper PUBLIC
  ${PROJECT_SOURCE_DIR}/include
  ${PROJECT_SOURCE_DIR}/third_party     # for <nlohmann/json.hpp>
)

# ---- lexer ini I/O ----
add_library(bucle_lexer_ini STATIC
  ${BUCHAR_SRC_DIR}/core/lexer/lexer_specs_ini.cpp
)
target_include_directories(bucle_lexer_ini PUBLIC ${BUCHAR_INCLUDE_DIR})
target_link_libraries(bucle_lexer_ini PUBLIC bucle_ini_wrapper)

# ---- shared CLI engines ----
add_library(bucle_cli_cmd_engines
  src/cli/cmd/lex_engine.cpp
  src/cli/cmd/parse_engine.cpp
  src/cli/cmd/compile_engine.cpp
  src/cli/manifest_utils.cpp
  src/cli/fs_utils.cpp
)
target_include_directories(bucle_cli_cmd_engines PUBLIC ${BUCHAR_INCLUDE_DIR})
target_link_libraries(bucle_cli_cmd_engines
  PUBLIC
    bucle_lang_registry
    bucle_json_wrapper
    bucle::lexer
    bucle::syntax
    bucle::parser       # for dynamic path
    bucle::ast_core
    bucle::ast_engine
    bucle_passes
    bucle_bir
    bucle_lowering
    bucle_llvmutil
)

# ---- passes (AST/BIR) ----
add_library(bucle_passes STATIC
  ${BUCHAR_SRC_DIR}/passes/pass_manager.cpp
  ${BUCHAR_SRC_DIR}/passes/pass_plan.cpp
  # headers are in include/, no need to list
)
target_include_directories(bucle_passes PUBLIC ${BUCHAR_INCLUDE_DIR})
target_link_libraries(bucle_passes PUBLIC bucle::ast_core)

# ---- BIR core ----
add_library(bucle_bir STATIC
  ${BUCHAR_SRC_DIR}/bir/builder.cpp
  ${BUCHAR_SRC_DIR}/bir/verifier.cpp
  ${BUCHAR_SRC_DIR}/bir/printer.cpp
)
target_include_directories(bucle_bir PUBLIC ${BUCHAR_INCLUDE_DIR})

# ---- lowering ----
add_library(bucle_lowering STATIC
  ${BUCHAR_SRC_DIR}/lowering/ast_to_bir.cpp
  ${BUCHAR_SRC_DIR}/lowering/bir_to_llvm.cpp
)
target_include_directories(bucle_lowering PUBLIC ${BUCHAR_INCLUDE_DIR} ${LLVM_INCLUDE_DIRS})
target_link_libraries(bucle_lowering
  PUBLIC
    bucle_bir
    bucle_passes
    bucle::ast_core
    bucle::ast_engine
    bucle::parser
    ${llvm_libs_bucle}
)

# ---- LLVM pipeline / emit ----
add_library(bucle_llvmutil STATIC
  ${BUCHAR_SRC_DIR}/llvm/pipeline.cpp
)
target_include_directories(bucle_llvmutil PUBLIC ${BUCHAR_INCLUDE_DIR} ${LLVM_INCLUDE_DIRS})
target_link_libraries(bucle_llvmutil PUBLIC ${llvm_libs_bucle})

# =============================
# Language frontends (A1/A2/A3, B2)
# =============================

# This function wires one language frontend according to its mode (Dev|Stable|Off).
# It also exports a few variables for use by the per-language "cut" CLI builder.
set(BUCHAR_FRONTENDS_BUILT "")

function(bucle_add_language_frontend L)
  string(TOUPPER "${L}" LU)
  # Read per-language mode from cache
  set(_MODE "${BUCHAR_LANG_${LU}_SOURCE}")

  set(_DEV_ROOT    "${BUCHAR_OUT_GEN}/languages/${L}")
  set(_STABLE_ROOT "${BUCHAR_LANG_DIR}/${L}")

  # Always take AST + interface from the stable tree
  file(GLOB_RECURSE _LANG_AST_SRCS      "${_STABLE_ROOT}/ast/src/*.cpp")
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

  add_library(bucle_lang_${L} STATIC
    ${_PROVIDER_SRC}
    ${_LANG_AST_SRCS}
    ${_PARSER_SRCS}
    ${_LEXER_SRCS}
  )
  add_library(bucle::lang_${L} ALIAS bucle_lang_${L})

  target_include_directories(bucle_lang_${L} PUBLIC
    ${BUCHAR_INCLUDE_DIR}
    ${_STABLE_ROOT}/ast/include
    ${_STABLE_ROOT}/interface/include
    ${_PARSER_INC}
    ${_LEXER_INC}
    ${PROJECT_SOURCE_DIR}/third_party     # for <nlohmann/json.hpp> if any lang TU needs it
  )

  target_link_libraries(bucle_lang_${L}
    PUBLIC bucle::lexer bucle::ast_core bucle::ast_engine
  )
  target_compile_features(bucle_lang_${L} PUBLIC cxx_std_17)
  target_compile_definitions(bucle_lang_${L} PRIVATE
    $<$<STREQUAL:${_MODE},Dev>:BUCHAR_LANG_${LU}_SOURCE_DEV=1>
    $<$<STREQUAL:${_MODE},Stable>:BUCHAR_LANG_${LU}_SOURCE_STABLE=1>
  )
  set_target_properties(bucle_lang_${L} PROPERTIES FOLDER "languages/${L}")

  # Export for parent scope (cut tool wiring)
  set(BUCHAR_LANG_${LU}_MODE        "${_MODE}"          PARENT_SCOPE)
  set(BUCHAR_LANG_${LU}_PARSER_INC  "${_PARSER_INC}"    PARENT_SCOPE)
  set(BUCHAR_LANG_${LU}_LEXER_INC   "${_LEXER_INC}"     PARENT_SCOPE)
  set(BUCHAR_LANG_${LU}_STABLE_ROOT "${_STABLE_ROOT}"   PARENT_SCOPE)

  # Mark as built
  set(BUCHAR_FRONTENDS_BUILT "${BUCHAR_FRONTENDS_BUILT};${L}" PARENT_SCOPE)
  message(STATUS "Language '${L}' wired from ${_MODE} sources.")
endfunction()

# Build selected languages
foreach(_L IN LISTS BUCHAR_ENABLED_LANGS)
  bucle_add_language_frontend("${_L}")
endforeach()

# Helper: any frontend built?
set(_ANY_FRONTEND FALSE)
if(BUCHAR_FRONTENDS_BUILT)
  string(LENGTH "${BUCHAR_FRONTENDS_BUILT}" _len_tmp)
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
    ${BUCHAR_INCLUDE_DIR}
    ${BUCHAR_LANG_DIR}/buchar/interface/include
    ${BUCHAR_LANG_DIR}/buchar/ast/include
    ${BUCHAR_LANG_BUCHAR_PARSER_INC}      # <-- add this
    ${BUCHAR_LANG_BUCHAR_LEXER_INC}       # <-- and this
    ${PROJECT_SOURCE_DIR}/third_party     # <-- needed for <nlohmann/json.hpp>
  )
  # No target_link_libraries() needed here; object files don’t link by themselves.
  set_target_properties(bucle_lang_buchar_provider_adapter PROPERTIES
    FOLDER "languages/buchar")
endif()

# ---- Pascalli provider adapter as OBJECTs ----
if(TARGET bucle_lang_pascalli)
  add_library(bucle_lang_pascalli_provider_adapter OBJECT
    languages/pascalli/interface/src/provider_adapter.cpp
  )
  target_include_directories(bucle_lang_pascalli_provider_adapter PUBLIC
    ${BUCHAR_INCLUDE_DIR}
    ${BUCHAR_LANG_DIR}/pascalli/interface/include
    ${BUCHAR_LANG_DIR}/pascalli/ast/include
    ${BUCHAR_LANG_PASCALLI_PARSER_INC}      # <-- add this
    ${BUCHAR_LANG_PASCALLI_LEXER_INC}       # <-- and this
    ${PROJECT_SOURCE_DIR}/third_party     # <-- needed for <nlohmann/json.hpp>
  )
  # No target_link_libraries() needed here; object files don’t link by themselves.
  set_target_properties(bucle_lang_pascalli_provider_adapter PROPERTIES
    FOLDER "languages/pascalli")
endif()

# =============================
# Per-language "cut" CLIs (B1)
# =============================
function(bucle_add_cut_cli L)
  if(NOT BUCHAR_BUILD_CUT_TOOLS)
    return()
  endif()
  if(NOT TARGET bucle_lang_${L})
    message(STATUS "Cut CLI for '${L}' skipped (frontend OFF or missing).")
    return()
  endif()

  string(TOUPPER "${L}" LU)
  set(_STABLE_ROOT "${BUCHAR_LANG_DIR}/${L}")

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
    ${BUCHAR_INCLUDE_DIR}
    ${_STABLE_ROOT}/interface/include
    ${_STABLE_ROOT}/ast/include
    ${BUCHAR_LANG_${LU}_PARSER_INC}
    ${BUCHAR_LANG_${LU}_LEXER_INC}
  )
  # THIS WILL NEED UPDATING IF CUT TOOLS WILL REDUCE THEIR FUNCTIONALITY
  # (e.g. no dynamic lexing, no dynamic parsing, etc.)
  # Link like bucle does: needs CodeParser (parser) and generator helpers too.
  target_link_libraries(${L} PRIVATE
    cxxopts
    bucle_json_wrapper
    bucle::lexer
    bucle::syntax
    bucle::ast_core
    bucle::ast_engine
    bucle::parser        # <-- fixes unresolved CodeParser::* symbols
    bucle_cppgen         # parity with bucle parse command
    bucle::lang_${L}
    bucle_lexer_ini      # parity with bucle when using lex presets/INI
    bucle_cli_cmd_engines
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
if(BUCHAR_BUILD_TOOLS)
  # If no language frontends are built (all Off), force bucle to include only 'gen' (A3).
  set(_ENABLE_LEX ${BUCHAR_CLI_LEX})
  set(_ENABLE_PARSE ${BUCHAR_CLI_PARSE})
  set(_ENABLE_SUBMIT ${BUCHAR_CLI_SUBMIT})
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
        ${BUCHAR_SRC_DIR}/tools/bucle/commands/lex_command.cpp
        ${BUCHAR_SRC_DIR}/tools/bucle/commands/lex_command.hpp
      )
      target_compile_definitions(cmd_lex PRIVATE BUCHAR_CLI_LEX=1)
      target_include_directories(cmd_lex PRIVATE 
        ${BUCHAR_INCLUDE_DIR}
        ${BUCHAR_LANG_DIR}/buchar/interface/include
        ${BUCHAR_LANG_DIR}/buchar/ast/include
      )
      target_link_libraries(cmd_lex PRIVATE bucle_json_wrapper cxxopts bucle::lexer bucle::syntax)
    else()
      message(STATUS "bucle: 'lex' command disabled (Buchar frontend not built).")
      set(_ENABLE_LEX OFF)
    endif()
  endif()

  if(BUCHAR_CLI_GEN)
    add_library(cmd_gen OBJECT
      ${BUCHAR_SRC_DIR}/tools/bucle/commands/gen_command.cpp
      ${BUCHAR_SRC_DIR}/tools/bucle/commands/gen_command.hpp
    )
    target_compile_definitions(cmd_gen PRIVATE BUCHAR_CLI_GEN=1)
    target_include_directories(cmd_gen PRIVATE ${BUCHAR_INCLUDE_DIR})
    target_link_libraries(cmd_gen PRIVATE bucle_json_wrapper cxxopts bucle_cppgen bucle::lexer bucle::syntax)
  endif()

  if(_ENABLE_PARSE)
    # Current parse command uses Buchar provider headers; only build if Buchar frontend exists
    if(TARGET bucle_lang_buchar)
      add_library(cmd_parse OBJECT
        ${BUCHAR_SRC_DIR}/tools/bucle/commands/parse_command.cpp
        ${BUCHAR_SRC_DIR}/tools/bucle/commands/parse_command.hpp
      )
      target_compile_definitions(cmd_parse PRIVATE BUCHAR_CLI_PARSE=1)
      target_include_directories(cmd_parse PRIVATE
        ${BUCHAR_INCLUDE_DIR}
        ${BUCHAR_LANG_DIR}/buchar/interface/include
        ${BUCHAR_LANG_DIR}/buchar/ast/include
      )
      target_link_libraries(cmd_parse PRIVATE bucle_json_wrapper parser bucle_cppgen cxxopts bucle::lexer bucle::syntax)
    else()
      message(STATUS "bucle: 'parse' command disabled (Buchar frontend not built).")
      set(_ENABLE_PARSE OFF)
    endif()
  endif()

  if(_ENABLE_SUBMIT)
    # Current submit command uses Buchar provider headers; only build if Buchar frontend exists
    if(TARGET bucle_lang_buchar)
      add_library(cmd_submit OBJECT
        ${BUCHAR_SRC_DIR}/tools/bucle/commands/submit_command.cpp
        ${BUCHAR_SRC_DIR}/tools/bucle/commands/submit_command.hpp
      )
      target_compile_definitions(cmd_submit PRIVATE BUCHAR_CLI_SUBMIT=1)
      target_include_directories(cmd_submit PRIVATE
        ${BUCHAR_INCLUDE_DIR}
        ${BUCHAR_LANG_DIR}/buchar/interface/include
        ${BUCHAR_LANG_DIR}/buchar/ast/include
      )
      target_link_libraries(cmd_submit PRIVATE bucle_json_wrapper parser bucle_cppgen cxxopts bucle::lexer bucle::syntax)
    else()
      message(STATUS "bucle: 'submit' command disabled (Buchar frontend not built).")
      set(_ENABLE_SUBMIT OFF)
    endif()
  endif()

  # compile command (always available; uses shared engines)
  add_library(cmd_compile OBJECT
    ${BUCHAR_SRC_DIR}/tools/bucle/commands/compile_command.cpp
    ${BUCHAR_SRC_DIR}/tools/bucle/commands/compile_command.hpp
  )
  target_include_directories(cmd_compile PRIVATE ${BUCHAR_INCLUDE_DIR} ${LLVM_INCLUDE_DIRS})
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
    ${BUCHAR_SRC_DIR}/tools/bucle/cli/main.cpp
    ${BUCHAR_SRC_DIR}/tools/bucle/cli/registry.cpp
    $<$<BOOL:${_ENABLE_LEX}>:$<TARGET_OBJECTS:cmd_lex>>
    $<$<BOOL:${BUCHAR_CLI_GEN}>:$<TARGET_OBJECTS:cmd_gen>>
    $<$<BOOL:${_ENABLE_PARSE}>:$<TARGET_OBJECTS:cmd_parse>>
    $<$<BOOL:${_ENABLE_SUBMIT}>:$<TARGET_OBJECTS:cmd_submit>>
    $<TARGET_OBJECTS:cmd_compile>
  )
  target_include_directories(bucle PRIVATE ${BUCHAR_INCLUDE_DIR})
  # Ensure the provider registrar object is linked into bucle
  if(TARGET bucle_lang_buchar_provider_adapter)
    target_sources(bucle PRIVATE $<TARGET_OBJECTS:bucle_lang_buchar_provider_adapter>)
  endif()
  # Register Pascalli provider in the swiss-army CLI as well
  if(TARGET bucle_lang_pascalli_provider_adapter)
    target_sources(bucle PRIVATE $<TARGET_OBJECTS:bucle_lang_pascalli_provider_adapter>)
  endif()
  target_link_libraries(bucle PRIVATE
    bucle_json_wrapper 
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
    $<$<OR:$<BOOL:${BUCHAR_CLI_GEN}>,$<BOOL:${_ENABLE_PARSE}>>:bucle_cppgen>
    $<$<BOOL:${_ENABLE_PARSE}>:bucle::parser>
    $<$<BOOL:${_ENABLE_LEX}>:bucle_lexer_ini>
  )
  # Link all built language frontends into bucle
  foreach(_L IN LISTS BUCHAR_FRONTENDS_BUILT)
    if(TARGET bucle_lang_${_L})
      target_link_libraries(bucle PRIVATE bucle::lang_${_L})
    endif()
  endforeach()
endif()


# =============================
# Examples (optional)
# =============================
if(BUCHAR_BUILD_EXAMPLES)
  function(bucle_example NAME)
    add_executable(${NAME} ${ARGN})
    target_include_directories(${NAME} PRIVATE ${BUCHAR_INCLUDE_DIR})
    set_target_properties(${NAME} PROPERTIES FOLDER "examples")
  endfunction()

  # Lexer examples
  bucle_example(example_lexer_text            ${BUCHAR_SRC_DIR}/examples/lexer/demo_lexer_text/main.cpp)
  target_link_libraries(example_lexer_text     PRIVATE bucle::lexer)

  bucle_example(example_lexer_syntax          ${BUCHAR_SRC_DIR}/examples/lexer/demo_lexer_syntax/main.cpp)
  target_link_libraries(example_lexer_syntax   PRIVATE bucle::lexer bucle::syntax)

  # INI roundtrip
  bucle_example(example_lexer_specs_ini_roundtrip ${BUCHAR_SRC_DIR}/examples/ini/01_lexer_specs_ini_roundtrip.cpp)
  target_link_libraries(example_lexer_specs_ini_roundtrip PRIVATE bucle_lexer_ini)
endif()
