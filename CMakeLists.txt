cmake_minimum_required(VERSION 3.20)

project(buchar
  VERSION 0.1.0
  DESCRIPTION "Buchar: lexer/syntax/AST core, examples, and CLI tools"
  LANGUAGES CXX)

# =============================
# Options
# =============================
option(BUCHAR_BUILD_EXAMPLES           "Build example executables" ON)
option(BUCHAR_BUILD_TOOLS              "Build CLI tools (buchar)" ON)
option(BUCHAR_SILENCE_WARNINGS         "Disable all compiler warnings" ON)
option(BUCHAR_WARNINGS_AS_ERRORS       "Treat warnings as errors" OFF)

option(BUCHAR_CLI_LEX                  "Enable 'lex' command"   ON)
option(BUCHAR_CLI_GEN                  "Enable 'gen' command"   ON)
option(BUCHAR_CLI_PARSE                "Enable 'parse' command" ON)

# Choose how the hardcoded Buchar frontend is sourced:
#  Auto   – prefer Dev (out/generated/...) if present, else Stable (languages/...)
#  Dev    – only from out/generated/languages/buchar/*
#  Stable – only from languages/buchar/*
#  Off    – do not build the hardcoded frontend
set(BUCHAR_LANG_BUCHAR_SOURCE "stable" CACHE STRING "Buchar language source: Auto|Dev|Stable|Off")
set_property(CACHE BUCHAR_LANG_BUCHAR_SOURCE PROPERTY STRINGS Auto Dev Stable Off)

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
)
target_include_directories(ast_core PUBLIC ${BUCHAR_INCLUDE_DIR})
add_library(buchar::ast_core ALIAS ast_core)

# ---- ast_engine (assembler+computer) ----
add_library(ast_engine STATIC
  ${BUCHAR_SRC_DIR}/core/ast/ast_assembler_ir.cpp
  ${BUCHAR_SRC_DIR}/core/ast/ast_assembler_compiler.cpp
  ${BUCHAR_SRC_DIR}/core/ast/ast_assembler_exec.cpp
  ${BUCHAR_SRC_DIR}/core/ast/ast_computer.cpp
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

# =============================
# Hardcoded Language: Buchar
# =============================
set(_DEV_ROOT    "${BUCHAR_OUT_GEN}/languages/buchar")
set(_STABLE_ROOT "${BUCHAR_LANG_DIR}/buchar")

# Gather generated sources (recursive to include src/rules)
file(GLOB_RECURSE _DEV_PARSER_SRCS
  "${_DEV_ROOT}/parser/src/*.cpp"
)
file(GLOB_RECURSE _DEV_LEXER_SRCS
  "${_DEV_ROOT}/lexer/src/*.cpp"
)
file(GLOB_RECURSE _STABLE_PARSER_SRCS
  "${_STABLE_ROOT}/parser/src/*.cpp"
)
file(GLOB_RECURSE _STABLE_LEXER_SRCS
  "${_STABLE_ROOT}/lexer/src/*.cpp"
)

# Decide which set to use
set(_USE "none")
if(BUCHAR_LANG_BUCHAR_SOURCE STREQUAL "Off")
  set(_USE "none")
elseif(BUCHAR_LANG_BUCHAR_SOURCE STREQUAL "Dev")
  if(_DEV_PARSER_SRCS AND _DEV_LEXER_SRCS)
    set(_USE "dev")
  else()
    message(WARNING "BUCHAR_LANG_BUCHAR_SOURCE=Dev but no Dev sources under ${_DEV_ROOT}")
    set(_USE "none")
  endif()
elseif(BUCHAR_LANG_BUCHAR_SOURCE STREQUAL "Stable")
  if(_STABLE_PARSER_SRCS AND _STABLE_LEXER_SRCS)
    set(_USE "stable")
  else()
    message(WARNING "BUCHAR_LANG_BUCHAR_SOURCE=Stable but no Stable sources under ${_STABLE_ROOT}")
    set(_USE "none")
  endif()
else() # Auto
  if(_DEV_PARSER_SRCS AND _DEV_LEXER_SRCS)
    set(_USE "dev")
  elseif(_STABLE_PARSER_SRCS AND _STABLE_LEXER_SRCS)
    set(_USE "stable")
  else()
    set(_USE "none")
  endif()
endif()

if(_USE STREQUAL "none")
  message(STATUS "Buchar hardcoded frontend skipped (no generated sources).")
else()
  # Language AST sources (always from languages tree)
  set(_LANG_AST_SRCS
    ${BUCHAR_LANG_DIR}/buchar/ast/src/buchar_arithmetic.cpp
    ${BUCHAR_LANG_DIR}/buchar/ast/src/registry.cpp
  )

  # Provider glue file (optional, only if present in stable tree)
  set(_PROVIDER "${_STABLE_ROOT}/interface/src/provider_hardcoded.cpp")
  set(_PROVIDER_SRC "")
  if(EXISTS "${_PROVIDER}")
    set(_PROVIDER_SRC "${_PROVIDER}")
  endif()

  # Compose source list
  set(_BUCHAR_LANG_SRCS ${_PROVIDER_SRC} ${_LANG_AST_SRCS})
  if(_USE STREQUAL "dev")
    list(APPEND _BUCHAR_LANG_SRCS ${_DEV_PARSER_SRCS} ${_DEV_LEXER_SRCS})
  elseif(_USE STREQUAL "stable")
    list(APPEND _BUCHAR_LANG_SRCS ${_STABLE_PARSER_SRCS} ${_STABLE_LEXER_SRCS})
  endif()

  add_library(buchar_lang_buchar STATIC ${_BUCHAR_LANG_SRCS})
  add_library(buchar::lang_buchar ALIAS buchar_lang_buchar)

  # Includes for language frontend
  target_include_directories(buchar_lang_buchar PUBLIC
    ${BUCHAR_INCLUDE_DIR}
    ${BUCHAR_LANG_DIR}/buchar/ast/include
    ${BUCHAR_LANG_DIR}/buchar/interface/include
  )
  if(_USE STREQUAL "dev")
    message(STATUS ">>> Setting up Buchar frontend from DEV sources")
    target_include_directories(buchar_lang_buchar PUBLIC
      ${_DEV_ROOT}/parser/include
      ${_DEV_ROOT}/lexer/include
    )
  elseif(_USE STREQUAL "stable")
    message(STATUS ">>> Setting up Buchar frontend from STABLE sources")
    target_include_directories(buchar_lang_buchar PUBLIC
      ${_STABLE_ROOT}/parser/include
      ${_STABLE_ROOT}/lexer/include
    )
  endif()

  target_link_libraries(buchar_lang_buchar
    PUBLIC buchar::lexer buchar::ast_core buchar::ast_engine
  )
  target_compile_features(buchar_lang_buchar PUBLIC cxx_std_17)
  target_compile_definitions(buchar_lang_buchar PRIVATE
    $<$<STREQUAL:${_USE},dev>:BUCHAR_LANG_BUCHAR_SOURCE_DEV=1>
    $<$<STREQUAL:${_USE},stable>:BUCHAR_LANG_BUCHAR_SOURCE_STABLE=1>
  )
  set_target_properties(buchar_lang_buchar PROPERTIES FOLDER "languages/buchar")

  message(STATUS "Buchar hardcoded frontend wired from: ${_USE} sources")
endif()

# =============================
# Swiss-army CLI: buchar
# =============================
if(BUCHAR_BUILD_TOOLS)
  # Commands as object libs (enabled by options)
  if(BUCHAR_CLI_LEX)
    add_library(cmd_lex OBJECT
      ${BUCHAR_SRC_DIR}/tools/buchar/commands/lex_command.cpp
      ${BUCHAR_SRC_DIR}/tools/buchar/commands/lex_command.hpp
    )
    target_compile_definitions(cmd_lex PRIVATE BUCHAR_CLI_LEX=1)
    target_include_directories(cmd_lex PRIVATE 
      ${BUCHAR_INCLUDE_DIR}
      # For <buchar/langs/buchar/interface/provider_hardcoded.hpp>
      ${BUCHAR_LANG_DIR}/buchar/interface/include
      ${BUCHAR_LANG_DIR}/buchar/ast/include
    )
    target_link_libraries(cmd_lex PRIVATE buchar_json_wrapper cxxopts buchar::lexer buchar::syntax)
  endif()

  if(BUCHAR_CLI_GEN)
    add_library(cmd_gen OBJECT
      ${BUCHAR_SRC_DIR}/tools/buchar/commands/gen_command.cpp
      ${BUCHAR_SRC_DIR}/tools/buchar/commands/gen_command.hpp
    )
    target_compile_definitions(cmd_gen PRIVATE BUCHAR_CLI_GEN=1)
    target_include_directories(cmd_gen PRIVATE ${BUCHAR_INCLUDE_DIR})
    target_link_libraries(cmd_gen PRIVATE buchar_json_wrapper cxxopts buchar_cppgen buchar::lexer buchar::syntax)
  endif()

  if(BUCHAR_CLI_PARSE)
    add_library(cmd_parse OBJECT
      ${BUCHAR_SRC_DIR}/tools/buchar/commands/parse_command.cpp
      ${BUCHAR_SRC_DIR}/tools/buchar/commands/parse_command.hpp
    )
    target_compile_definitions(cmd_parse PRIVATE BUCHAR_CLI_PARSE=1)
    target_include_directories(cmd_parse PRIVATE
      ${BUCHAR_INCLUDE_DIR}
      # For <buchar/langs/buchar/interface/provider_hardcoded.hpp>
      ${BUCHAR_LANG_DIR}/buchar/interface/include
      ${BUCHAR_LANG_DIR}/buchar/ast/include
    )
    target_link_libraries(cmd_parse PRIVATE buchar_json_wrapper parser buchar_cppgen cxxopts buchar::lexer buchar::syntax)
  endif()

  add_executable(buchar
    ${BUCHAR_SRC_DIR}/tools/buchar/cli/main.cpp
    ${BUCHAR_SRC_DIR}/tools/buchar/cli/registry.cpp
    ${BUCHAR_SRC_DIR}/tools/buchar/cli/manifest_utils.cpp
  )
  target_include_directories(buchar PRIVATE ${BUCHAR_INCLUDE_DIR})
  target_link_libraries(buchar PRIVATE
    buchar_json_wrapper cxxopts
    buchar::lexer buchar::syntax buchar::ast_core buchar::ast_engine
    $<$<BOOL:${BUCHAR_CLI_LEX}>:cmd_lex>
    $<$<BOOL:${BUCHAR_CLI_LEX}>:buchar_lexer_ini>
    $<$<BOOL:${BUCHAR_CLI_GEN}>:cmd_gen>
    $<$<BOOL:${BUCHAR_CLI_PARSE}>:cmd_parse>
  )

  # Link the hardcoded Buchar frontend into the CLI if it exists
  if(TARGET buchar_lang_buchar)
    target_link_libraries(buchar PRIVATE buchar::lang_buchar)
  endif()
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
