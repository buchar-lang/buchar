cmake_minimum_required(VERSION 3.20)

project(buchar
  VERSION 0.1.0
  DESCRIPTION "Buchar: lexer/syntax/AST core, examples, and CLI tools"
  LANGUAGES CXX)

# =============================
# Options
# =============================
option(BUCHAR_BUILD_EXAMPLES           "Build example executables" ON)
option(BUCHAR_BUILD_TOOLS              "Build CLI tools (buchardk)" ON)
option(BUCHAR_BUILD_CUT_TOOLS          "Build per-language cut CLI tools" ON)

option(BUCHAR_SILENCE_WARNINGS         "Disable all compiler warnings" ON)
option(BUCHAR_WARNINGS_AS_ERRORS       "Treat warnings as errors" OFF)

option(BUCHAR_CLI_LEX                  "Enable 'lex' command (in buchardk)"   ON)
option(BUCHAR_CLI_GEN                  "Enable 'gen' command (in buchardk)"   ON)
option(BUCHAR_CLI_PARSE                "Enable 'parse' command (in buchardk)" ON)
option(BUCHAR_CLI_SUBMIT               "Enable 'submit' command (in buchardk)" ON)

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
add_library(buchar::ast_core ALIAS ast_core)

# ---- ast_engine (assembler+computer) ----
add_library(ast_engine STATIC
  ${BUCHAR_SRC_DIR}/core/ast/ast_assembler_ir.cpp
  ${BUCHAR_SRC_DIR}/core/ast/ast_assembler_compiler.cpp
  ${BUCHAR_SRC_DIR}/core/ast/ast_assembler_exec.cpp
)
target_include_directories(ast_engine PUBLIC ${BUCHAR_INCLUDE_DIR})
target_link_libraries(ast_engine PUBLIC buchar::ast_core)
add_library(buchar::ast_engine ALIAS ast_engine)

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
add_library(buchar::lexer ALIAS lexer)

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
add_library(buchar::syntax ALIAS syntax)

# ---- cppgen (generators) ----
add_library(buchar_cppgen STATIC
  ${BUCHAR_SRC_DIR}/core/cppgen/emit_lexer_spec.cpp
  ${BUCHAR_SRC_DIR}/core/cppgen/emit_code_parser.cpp
  ${BUCHAR_SRC_DIR}/core/cppgen/emit_parser_rules.cpp
  ${BUCHAR_SRC_DIR}/core/cppgen/first_sets.cpp
  ${BUCHAR_SRC_DIR}/core/cppgen/parser_ir.cpp
  ${BUCHAR_SRC_DIR}/core/cppgen/parser_ir_dump.cpp
  ${BUCHAR_SRC_DIR}/core/cppgen/lookahead.cpp  
)
target_include_directories(buchar_cppgen PUBLIC ${BUCHAR_INCLUDE_DIR})
target_link_libraries(buchar_cppgen PUBLIC buchar::lexer buchar::syntax)

# ---- parser (dynamic CodeParser runtime) ----
add_library(parser STATIC
  ${BUCHAR_SRC_DIR}/core/parser/code_parser.cpp
)
target_include_directories(parser PUBLIC ${BUCHAR_INCLUDE_DIR})
target_link_libraries(parser PUBLIC buchar::lexer buchar::syntax buchar::ast_engine)
add_library(buchar::parser ALIAS parser)

# ---- core registry ----
add_library(buchar_lang_registry
  src/core/lang/provider_registry.cpp
)
target_include_directories(buchar_lang_registry PUBLIC include)
target_link_libraries(buchar_lang_registry PUBLIC buchar_json_wrapper)

# ---- util wrappers (ini/json) ----
add_library(buchar_ini_wrapper STATIC
  ${BUCHAR_SRC_DIR}/util/buchar_ini_wrapper.cpp
)
target_include_directories(buchar_ini_wrapper PUBLIC ${BUCHAR_INCLUDE_DIR})

add_library(buchar_json_wrapper STATIC
  ${BUCHAR_SRC_DIR}/util/buchar_json_wrapper.cpp
)
target_include_directories(buchar_json_wrapper PUBLIC
  ${PROJECT_SOURCE_DIR}/include
  ${PROJECT_SOURCE_DIR}/third_party     # for <nlohmann/json.hpp>
)

# ---- lexer ini I/O ----
add_library(buchar_lexer_ini STATIC
  ${BUCHAR_SRC_DIR}/core/lexer/lexer_specs_ini.cpp
)
target_include_directories(buchar_lexer_ini PUBLIC ${BUCHAR_INCLUDE_DIR})
target_link_libraries(buchar_lexer_ini PUBLIC buchar_ini_wrapper)

# ---- shared CLI engines ----
add_library(buchar_cli_cmd_engines
  src/cli/cmd/lex_engine.cpp
  src/cli/cmd/parse_engine.cpp
  src/cli/manifest_utils.cpp
  src/cli/fs_utils.cpp
)
target_include_directories(buchar_cli_cmd_engines PUBLIC ${BUCHAR_INCLUDE_DIR})
target_link_libraries(buchar_cli_cmd_engines
  PUBLIC
    buchar_lang_registry
    buchar_json_wrapper
    buchar::lexer
    buchar::syntax
    buchar::parser       # for dynamic path
    buchar::ast_core
    buchar::ast_engine
)

# =============================
# Language frontends (A1/A2/A3, B2)
# =============================

# This function wires one language frontend according to its mode (Dev|Stable|Off).
# It also exports a few variables for use by the per-language "cut" CLI builder.
set(BUCHAR_FRONTENDS_BUILT "")

function(buchar_add_language_frontend L)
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

  add_library(buchar_lang_${L} STATIC
    ${_PROVIDER_SRC}
    ${_LANG_AST_SRCS}
    ${_PARSER_SRCS}
    ${_LEXER_SRCS}
  )
  add_library(buchar::lang_${L} ALIAS buchar_lang_${L})

  target_include_directories(buchar_lang_${L} PUBLIC
    ${BUCHAR_INCLUDE_DIR}
    ${_STABLE_ROOT}/ast/include
    ${_STABLE_ROOT}/interface/include
    ${_PARSER_INC}
    ${_LEXER_INC}
    ${PROJECT_SOURCE_DIR}/third_party     # for <nlohmann/json.hpp> if any lang TU needs it
  )

  target_link_libraries(buchar_lang_${L}
    PUBLIC buchar::lexer buchar::ast_core buchar::ast_engine
  )
  target_compile_features(buchar_lang_${L} PUBLIC cxx_std_17)
  target_compile_definitions(buchar_lang_${L} PRIVATE
    $<$<STREQUAL:${_MODE},Dev>:BUCHAR_LANG_${LU}_SOURCE_DEV=1>
    $<$<STREQUAL:${_MODE},Stable>:BUCHAR_LANG_${LU}_SOURCE_STABLE=1>
  )
  set_target_properties(buchar_lang_${L} PROPERTIES FOLDER "languages/${L}")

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
  buchar_add_language_frontend("${_L}")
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
if(TARGET buchar_lang_buchar)
  add_library(buchar_lang_buchar_provider_adapter OBJECT
    languages/buchar/interface/src/provider_adapter.cpp
  )
  target_include_directories(buchar_lang_buchar_provider_adapter PUBLIC
    ${BUCHAR_INCLUDE_DIR}
    ${BUCHAR_LANG_DIR}/buchar/interface/include
    ${BUCHAR_LANG_DIR}/buchar/ast/include
    ${BUCHAR_LANG_BUCHAR_PARSER_INC}      # <-- add this
    ${BUCHAR_LANG_BUCHAR_LEXER_INC}       # <-- and this
    ${PROJECT_SOURCE_DIR}/third_party     # <-- needed for <nlohmann/json.hpp>
  )
  # No target_link_libraries() needed here; object files don’t link by themselves.
  set_target_properties(buchar_lang_buchar_provider_adapter PROPERTIES
    FOLDER "languages/buchar")
endif()

# ---- Pascalli provider adapter as OBJECTs ----
if(TARGET buchar_lang_pascalli)
  add_library(buchar_lang_pascalli_provider_adapter OBJECT
    languages/pascalli/interface/src/provider_adapter.cpp
  )
  target_include_directories(buchar_lang_pascalli_provider_adapter PUBLIC
    ${BUCHAR_INCLUDE_DIR}
    ${BUCHAR_LANG_DIR}/pascalli/interface/include
    ${BUCHAR_LANG_DIR}/pascalli/ast/include
    ${BUCHAR_LANG_PASCALLI_PARSER_INC}      # <-- add this
    ${BUCHAR_LANG_PASCALLI_LEXER_INC}       # <-- and this
    ${PROJECT_SOURCE_DIR}/third_party     # <-- needed for <nlohmann/json.hpp>
  )
  # No target_link_libraries() needed here; object files don’t link by themselves.
  set_target_properties(buchar_lang_pascalli_provider_adapter PROPERTIES
    FOLDER "languages/pascalli")
endif()

# =============================
# Per-language "cut" CLIs (B1)
# =============================
function(buchar_add_cut_cli L)
  if(NOT BUCHAR_BUILD_CUT_TOOLS)
    return()
  endif()
  if(NOT TARGET buchar_lang_${L})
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
  if(TARGET buchar_lang_${L}_provider_adapter)
    target_sources(${L} PRIVATE $<TARGET_OBJECTS:buchar_lang_${L}_provider_adapter>)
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
  # Link like buchardk does: needs CodeParser (parser) and generator helpers too.
  target_link_libraries(${L} PRIVATE
    cxxopts
    buchar_json_wrapper
    buchar::lexer
    buchar::syntax
    buchar::ast_core
    buchar::ast_engine
    buchar::parser        # <-- fixes unresolved CodeParser::* symbols
    buchar_cppgen         # parity with buchardk parse command
    buchar::lang_${L}
    buchar_lexer_ini      # parity with buchardk when using lex presets/INI
    buchar_cli_cmd_engines
  )
  set_target_properties(${L} PROPERTIES FOLDER "tools/${L}")
  message(STATUS "Cut CLI built: '${L}'")
endfunction()

# Build cut tool for Buchar if available now (others will plug in later the same way)
buchar_add_cut_cli("buchar")
buchar_add_cut_cli("pascalli")

# =============================
# Swiss-army CLI: buchardk (buchar development kit)
# =============================
if(BUCHAR_BUILD_TOOLS)
  # If no language frontends are built (all Off), force buchardk to include only 'gen' (A3).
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
    if(TARGET buchar_lang_buchar)
      add_library(cmd_lex OBJECT
        ${BUCHAR_SRC_DIR}/tools/buchardk/commands/lex_command.cpp
        ${BUCHAR_SRC_DIR}/tools/buchardk/commands/lex_command.hpp
      )
      target_compile_definitions(cmd_lex PRIVATE BUCHAR_CLI_LEX=1)
      target_include_directories(cmd_lex PRIVATE 
        ${BUCHAR_INCLUDE_DIR}
        ${BUCHAR_LANG_DIR}/buchar/interface/include
        ${BUCHAR_LANG_DIR}/buchar/ast/include
      )
      target_link_libraries(cmd_lex PRIVATE buchar_json_wrapper cxxopts buchar::lexer buchar::syntax)
    else()
      message(STATUS "buchardk: 'lex' command disabled (Buchar frontend not built).")
      set(_ENABLE_LEX OFF)
    endif()
  endif()

  if(BUCHAR_CLI_GEN)
    add_library(cmd_gen OBJECT
      ${BUCHAR_SRC_DIR}/tools/buchardk/commands/gen_command.cpp
      ${BUCHAR_SRC_DIR}/tools/buchardk/commands/gen_command.hpp
    )
    target_compile_definitions(cmd_gen PRIVATE BUCHAR_CLI_GEN=1)
    target_include_directories(cmd_gen PRIVATE ${BUCHAR_INCLUDE_DIR})
    target_link_libraries(cmd_gen PRIVATE buchar_json_wrapper cxxopts buchar_cppgen buchar::lexer buchar::syntax)
  endif()

  if(_ENABLE_PARSE)
    # Current parse command uses Buchar provider headers; only build if Buchar frontend exists
    if(TARGET buchar_lang_buchar)
      add_library(cmd_parse OBJECT
        ${BUCHAR_SRC_DIR}/tools/buchardk/commands/parse_command.cpp
        ${BUCHAR_SRC_DIR}/tools/buchardk/commands/parse_command.hpp
      )
      target_compile_definitions(cmd_parse PRIVATE BUCHAR_CLI_PARSE=1)
      target_include_directories(cmd_parse PRIVATE
        ${BUCHAR_INCLUDE_DIR}
        ${BUCHAR_LANG_DIR}/buchar/interface/include
        ${BUCHAR_LANG_DIR}/buchar/ast/include
      )
      target_link_libraries(cmd_parse PRIVATE buchar_json_wrapper parser buchar_cppgen cxxopts buchar::lexer buchar::syntax)
    else()
      message(STATUS "buchardk: 'parse' command disabled (Buchar frontend not built).")
      set(_ENABLE_PARSE OFF)
    endif()
  endif()

  if(_ENABLE_SUBMIT)
    # Current submit command uses Buchar provider headers; only build if Buchar frontend exists
    if(TARGET buchar_lang_buchar)
      add_library(cmd_submit OBJECT
        ${BUCHAR_SRC_DIR}/tools/buchardk/commands/submit_command.cpp
        ${BUCHAR_SRC_DIR}/tools/buchardk/commands/submit_command.hpp
      )
      target_compile_definitions(cmd_submit PRIVATE BUCHAR_CLI_SUBMIT=1)
      target_include_directories(cmd_submit PRIVATE
        ${BUCHAR_INCLUDE_DIR}
        ${BUCHAR_LANG_DIR}/buchar/interface/include
        ${BUCHAR_LANG_DIR}/buchar/ast/include
      )
      target_link_libraries(cmd_submit PRIVATE buchar_json_wrapper parser buchar_cppgen cxxopts buchar::lexer buchar::syntax)
    else()
      message(STATUS "buchardk: 'submit' command disabled (Buchar frontend not built).")
      set(_ENABLE_SUBMIT OFF)
    endif()
  endif()

  add_executable(buchardk
    ${BUCHAR_SRC_DIR}/tools/buchardk/cli/main.cpp
    ${BUCHAR_SRC_DIR}/tools/buchardk/cli/registry.cpp
    # ${BUCHAR_SRC_DIR}/tools/buchardk/cli/manifest_utils.cpp
    # ${BUCHAR_SRC_DIR}/tools/buchardk/cli/fs_utils.cpp
    $<$<BOOL:${_ENABLE_LEX}>:$<TARGET_OBJECTS:cmd_lex>>
    $<$<BOOL:${BUCHAR_CLI_GEN}>:$<TARGET_OBJECTS:cmd_gen>>
    $<$<BOOL:${_ENABLE_PARSE}>:$<TARGET_OBJECTS:cmd_parse>>
    $<$<BOOL:${_ENABLE_SUBMIT}>:$<TARGET_OBJECTS:cmd_submit>>
  )
  target_include_directories(buchardk PRIVATE ${BUCHAR_INCLUDE_DIR})
  # Ensure the provider registrar object is linked into buchardk
  if(TARGET buchar_lang_buchar_provider_adapter)
    target_sources(buchardk PRIVATE $<TARGET_OBJECTS:buchar_lang_buchar_provider_adapter>)
  endif()
  # Register Pascalli provider in the swiss-army CLI as well
  if(TARGET buchar_lang_pascalli_provider_adapter)
    target_sources(buchardk PRIVATE $<TARGET_OBJECTS:buchar_lang_pascalli_provider_adapter>)
  endif()
  target_link_libraries(buchardk PRIVATE
    buchar_json_wrapper 
    cxxopts
    buchar::lexer 
    buchar::syntax 
    buchar::ast_core 
    buchar::ast_engine
    buchar_cli_cmd_engines
    # Link libs required by OBJECT command sources:
    # - gen command needs buchar_cppgen
    # - parse command needs buchar::parser (and sometimes cppgen helpers)
    $<$<OR:$<BOOL:${BUCHAR_CLI_GEN}>,$<BOOL:${_ENABLE_PARSE}>>:buchar_cppgen>
    $<$<BOOL:${_ENABLE_PARSE}>:buchar::parser>
    $<$<BOOL:${_ENABLE_LEX}>:buchar_lexer_ini>
  )
  # Link all built language frontends into buchardk
  foreach(_L IN LISTS BUCHAR_FRONTENDS_BUILT)
    if(TARGET buchar_lang_${_L})
      target_link_libraries(buchardk PRIVATE buchar::lang_${_L})
    endif()
  endforeach()
endif()


# =============================
# Examples (optional)
# =============================
if(BUCHAR_BUILD_EXAMPLES)
  function(buchar_example NAME)
    add_executable(${NAME} ${ARGN})
    target_include_directories(${NAME} PRIVATE ${BUCHAR_INCLUDE_DIR})
    set_target_properties(${NAME} PROPERTIES FOLDER "examples")
  endfunction()

  # Lexer examples
  buchar_example(example_lexer_text            ${BUCHAR_SRC_DIR}/examples/lexer/demo_lexer_text/main.cpp)
  target_link_libraries(example_lexer_text     PRIVATE buchar::lexer)

  buchar_example(example_lexer_syntax          ${BUCHAR_SRC_DIR}/examples/lexer/demo_lexer_syntax/main.cpp)
  target_link_libraries(example_lexer_syntax   PRIVATE buchar::lexer buchar::syntax)

  # INI roundtrip
  buchar_example(example_lexer_specs_ini_roundtrip ${BUCHAR_SRC_DIR}/examples/ini/01_lexer_specs_ini_roundtrip.cpp)
  target_link_libraries(example_lexer_specs_ini_roundtrip PRIVATE buchar_lexer_ini)
endif()
