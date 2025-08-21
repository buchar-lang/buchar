cmake_minimum_required(VERSION 3.20)

project(buchar
  VERSION 0.1.0
  DESCRIPTION "Buchar: lexer/syntax/AST core, examples, and CLI tools"
  LANGUAGES CXX)

# =============================
# Options
# =============================
option(BUCHAR_BUILD_EXAMPLES "Build example executables" ON)
option(BUCHAR_BUILD_TOOLS    "Build CLI tools (bucharp, bucharx)" ON)
option(BUCHAR_WARNINGS_AS_ERRORS "Treat warnings as errors" OFF)

# --- toggles for commands ---
option(BUCHAR_CLI_LEX "Enable 'lex' command"   ON)
option(BUCHAR_CLI_GEN "Build support for 'buchar gen'" ON)
#option(BUCHAR_CLI_PARSE "Enable 'parse' command" ON)


# =============================
# Basics
# =============================
# Keep C++17 (matches your last known-good)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Put exe/lib outputs inside the build tree (bin/lib + per-config subdir)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin/$<CONFIG>")
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/lib/$<CONFIG>")
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/lib/$<CONFIG>")

# Paths
set(BUCHAR_ROOT         ${CMAKE_CURRENT_SOURCE_DIR})
set(BUCHAR_INCLUDE_DIR  ${BUCHAR_ROOT}/include)      # public headers live here
set(BUCHAR_SRC_DIR      ${BUCHAR_ROOT}/src)
set(BUCHAR_THIRD_PARTY  ${BUCHAR_ROOT}/third_party)

# IDE folders
set_property(GLOBAL PROPERTY USE_FOLDERS ON)

# ---- Warning control ---------------------------------------------------------
# Turn this ON to suppress *all* compiler warnings (development phase)
option(BUCHAR_SILENCE_WARNINGS "Disable all compiler warnings" ON)
# Keep "warnings as errors" OFF when silencing warnings
set(BUCHAR_WARNINGS_AS_ERRORS OFF CACHE BOOL "Treat warnings as errors" FORCE)

# Apply warning flags
if(BUCHAR_SILENCE_WARNINGS)
  if(MSVC)
    add_compile_options(/W0)                 # MSVC & ClangCL
  else()
    add_compile_options(-w)                  # Clang/GCC
  endif()
else()
  # Normal warning levels (if/when you want them back)
  if(MSVC)
    add_compile_options(/permissive- /W4 /EHsc /Zc:__cplusplus /bigobj /utf-8)
  else()
    add_compile_options(-Wall -Wextra -Wpedantic -fexceptions)
  endif()
  if(BUCHAR_WARNINGS_AS_ERRORS)
    if(MSVC)
      add_compile_options(/WX)
    else()
      add_compile_options(-Werror)
    endif()
  endif()
endif()

# Optional: function to silence a specific target regardless of global toggle
function(buchar_disable_warnings target)
  if(MSVC)
    target_compile_options(${target} PRIVATE /W0)
  else()
    target_compile_options(${target} PRIVATE -w)
  endif()
endfunction()

# =============================
# Global compile options/defs
# =============================
# Exceptions + warnings tuned per compiler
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

# Common Windows-friendly defines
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
# Libraries (public headers under include/buchar/**)
# =============================

# ---- ast_core ----
add_library(ast_core STATIC
  ${BUCHAR_SRC_DIR}/core/ast/ast_arithmetic.cpp
  ${BUCHAR_SRC_DIR}/core/ast/ast_kernel.cpp
  ${BUCHAR_SRC_DIR}/core/ast/ast_node_factory.cpp
  ${BUCHAR_SRC_DIR}/core/ast/ast_node_print.cpp
)
target_include_directories(ast_core PUBLIC ${BUCHAR_INCLUDE_DIR})
add_library(buchar::ast_core ALIAS ast_core)

# ---- ast_engine ----
add_library(ast_engine STATIC
  ${BUCHAR_SRC_DIR}/core/ast/ast_assembler_engine.cpp
  ${BUCHAR_SRC_DIR}/core/ast/ast_computer.cpp
)
target_include_directories(ast_engine PUBLIC ${BUCHAR_INCLUDE_DIR})
target_link_libraries(ast_engine PUBLIC ast_core)
add_library(buchar::ast_engine ALIAS ast_engine)

# ---- lexer ----
add_library(lexer STATIC
  ${BUCHAR_SRC_DIR}/core/lexer/lexer_config.cpp
  ${BUCHAR_SRC_DIR}/core/lexer/lexer_engine.cpp
  ${BUCHAR_SRC_DIR}/core/lexer/lexer_kernel.cpp
  ${BUCHAR_SRC_DIR}/core/lexer/lexer_source_stack.cpp
  ${BUCHAR_SRC_DIR}/core/lexer/token_names.cpp
  ${BUCHAR_SRC_DIR}/core/lexer/token_print.cpp
)
target_include_directories(lexer PUBLIC ${BUCHAR_INCLUDE_DIR})
add_library(buchar::lexer ALIAS lexer)

# ---- syntax ----
add_library(syntax STATIC
  ${BUCHAR_SRC_DIR}/core/syntax/syntax_parser.cpp
  ${BUCHAR_SRC_DIR}/core/syntax/syntax_specs.cpp
)
target_include_directories(syntax PUBLIC ${BUCHAR_INCLUDE_DIR})
# Link to ast_engine only if your syntax layer actually depends on it.
# target_link_libraries(syntax PUBLIC ast_engine)
add_library(buchar::syntax ALIAS syntax)

# ---- syntax utils ----
add_library(buchar_syntaxutil STATIC
    src/core/syntax/terminal_catalog.cpp
    src/core/syntax/catalog_to_lexerspec.cpp
    src/core/syntax/lexerspec_export.cpp
)
target_include_directories(buchar_syntaxutil PUBLIC include)
target_compile_features(buchar_syntaxutil PUBLIC cxx_std_17)

# ---- cppgen ----
add_library(buchar_cppgen STATIC
    src/core/cppgen/emit_lexer_spec.cpp
)
target_include_directories(buchar_cppgen PUBLIC include)
target_compile_features(buchar_cppgen PUBLIC cxx_std_17)
target_link_libraries(buchar_cppgen
    PUBLIC buchar_syntaxutil
    # PUBLIC buchar_lexer         # ← if you have a lexer core lib target
)

# ---- parser ----
add_library(parser STATIC
  ${BUCHAR_SRC_DIR}/core/parser/code_parser.cpp
)
target_include_directories(parser PUBLIC ${BUCHAR_INCLUDE_DIR})
target_compile_features(parser PUBLIC cxx_std_20)
# If parser uses AST assembler/computer directly, also link ast_engine:
# target_link_libraries(parser PUBLIC ast_engine)
add_library(buchar::parser ALIAS parser)

# ---- util/ini ----
add_library(buchar_ini STATIC
  ${BUCHAR_SRC_DIR}/util/ini.cpp
)
target_include_directories(buchar_ini PUBLIC ${PROJECT_SOURCE_DIR}/include)

# ---- lexer ini I/O ----
add_library(buchar_lexer_ini STATIC
  ${BUCHAR_SRC_DIR}/core/lexer/lexer_specs_ini.cpp
)
target_include_directories(buchar_lexer_ini PUBLIC ${PROJECT_SOURCE_DIR}/include)
target_link_libraries(buchar_lexer_ini PUBLIC buchar_ini)
target_compile_features(buchar_lexer_ini PUBLIC cxx_std_17)

# ---- generated ----
add_library(buchar_generated STATIC
  ${BUCHAR_SRC_DIR}/generated/lexer_specs.cpp
)
target_include_directories(buchar_generated PUBLIC ${PROJECT_SOURCE_DIR}/include)

# =============================
# Buchar's Swiss-army CLI tool
# =============================

# Object libraries compile each command independently
if(BUCHAR_CLI_LEX)
  add_library(cmd_lex OBJECT
    src/tools/buchar/commands/lex_command.cpp
    src/tools/buchar/commands/lex_command.hpp
  )
  target_compile_definitions(cmd_lex PRIVATE BUCHAR_CLI_LEX=1)
  target_include_directories(cmd_lex PRIVATE ${PROJECT_SOURCE_DIR}/include)
  target_link_libraries(cmd_lex PRIVATE cxxopts buchar::lexer buchar::syntax)
endif()

if (BUCHAR_CLI_GEN)
   add_library(cmd_gen OBJECT
     src/tools/buchar/commands/gen_command.cpp
     src/tools/buchar/commands/gen_command.hpp
   )
  target_compile_definitions(cmd_gen PRIVATE BUCHAR_CLI_GEN=1)
  target_include_directories(cmd_gen PRIVATE ${PROJECT_SOURCE_DIR}/include)
  target_link_libraries(cmd_gen PRIVATE buchar_syntaxutil buchar_cppgen cxxopts buchar::lexer buchar::syntax)
endif()

# if(BUCHAR_CLI_PARSE)
#   add_library(cmd_parse OBJECT
#     src/tools/b uchar/commands/parse_command.cpp
#     src/tools/b uchar/commands/parse_command.hpp
#   )
#   target_include_directories(cmd_parse PRIVATE ${PROJECT_SOURCE_DIR}/include)
#   target_link_libraries(cmd_parse PRIVATE cxxopts buchar::lexer buchar::syntax buchar::ast_core buchar::ast_engine)
# endif()

# The single CLI executable links whichever commands are enabled
add_executable(buchar
  src/tools/buchar/cli/main.cpp
  src/tools/buchar/cli/registry.cpp
)
target_include_directories(buchar PRIVATE ${PROJECT_SOURCE_DIR}/include)
target_link_libraries(buchar PRIVATE
  cxxopts
  buchar_syntaxutil
  buchar_cppgen
  buchar::lexer buchar::syntax buchar::ast_core buchar::ast_engine
  $<$<BOOL:${BUCHAR_CLI_LEX}>:cmd_lex>
  $<$<BOOL:${BUCHAR_CLI_LEX}>:buchar_lexer_ini> 
  $<$<BOOL:${BUCHAR_CLI_GEN}>:cmd_gen>
  $<$<BOOL:${BUCHAR_CLI_GEN}>:buchar_generated>
  # $<$<BOOL:${BUCHAR_CLI_PARSE}>:cmd_parse>
  # $<$<BOOL:${BUCHAR_CLI_GEN}>:cmd_gen>
)


# =============================
# CLI tools (optional)
# =============================
if(BUCHAR_BUILD_TOOLS)
  # bucharp (AST parser CLI)
  add_executable(bucharp
    ${BUCHAR_SRC_DIR}/tools/buchar_AST_parser/main.cpp
  )
  target_link_libraries(bucharp PRIVATE
    lexer syntax ast_core ast_engine parser cxxopts buchar_syntaxutil buchar_cppgen
  )
  target_include_directories(bucharp PRIVATE
    ${BUCHAR_INCLUDE_DIR}                                   # public headers (<buchar/...>)
    ${BUCHAR_SRC_DIR}/tools/buchar_AST_parser               # tool-local headers (code_parser.hpp)
  )
  set_target_properties(bucharp PROPERTIES FOLDER "tools")

  # bucharx (legacy syntax checker CLI)
  add_executable(bucharx
    ${BUCHAR_SRC_DIR}/tools/buchar_syntax_checker/bucharx.cpp
    ${BUCHAR_SRC_DIR}/tools/buchar_syntax_checker/code_checker.cpp
  )
  target_link_libraries(bucharx PRIVATE
    lexer syntax cxxopts buchar_syntaxutil buchar_cppgen
  )
  target_include_directories(bucharx PRIVATE
    ${BUCHAR_INCLUDE_DIR}
    ${BUCHAR_SRC_DIR}/tools/buchar_syntax_checker
  )
  set_target_properties(bucharx PROPERTIES FOLDER "tools")
endif()

# =============================
# Examples (optional)
# =============================
if(BUCHAR_BUILD_EXAMPLES)
  function(buchar_example NAME)
    add_executable(${NAME} ${ARGN})
    # add public headers explicitly for examples, too
    target_include_directories(${NAME} PRIVATE ${BUCHAR_INCLUDE_DIR})
    set_target_properties(${NAME} PROPERTIES FOLDER "examples")
  endfunction()

  # AST examples
  buchar_example(example_ast_01_factory        ${BUCHAR_SRC_DIR}/examples/ast/01_ast_factory.cpp)
  target_link_libraries(example_ast_01_factory PRIVATE ast_core ast_engine)

  buchar_example(example_ast_02_engine         ${BUCHAR_SRC_DIR}/examples/ast/02_ast_engine.cpp)
  target_link_libraries(example_ast_02_engine  PRIVATE ast_core ast_engine)

  buchar_example(example_ast_03_setfield       ${BUCHAR_SRC_DIR}/examples/ast/03_ast_setfield.cpp)
  target_link_libraries(example_ast_03_setfield PRIVATE ast_core ast_engine)

  buchar_example(example_ast_04_setnode        ${BUCHAR_SRC_DIR}/examples/ast/04_ast_setnode.cpp)
  target_link_libraries(example_ast_04_setnode PRIVATE ast_core ast_engine)

  buchar_example(example_ast_05_step_by_step   ${BUCHAR_SRC_DIR}/examples/ast/05_ast_step_by_step.cpp)
  target_link_libraries(example_ast_05_step_by_step PRIVATE ast_core ast_engine)

  buchar_example(example_ast_06_placeholders   ${BUCHAR_SRC_DIR}/examples/ast/06_ast_placeholders.cpp)
  target_link_libraries(example_ast_06_placeholders PRIVATE ast_core ast_engine)

  buchar_example(example_ast_07_print          ${BUCHAR_SRC_DIR}/examples/ast/07_ast_print.cpp)
  target_link_libraries(example_ast_07_print   PRIVATE ast_core ast_engine)

  # Lexer examples
  buchar_example(example_lexer_text            ${BUCHAR_SRC_DIR}/examples/lexer/demo_lexer_text/main.cpp)
  target_link_libraries(example_lexer_text     PRIVATE lexer)

  buchar_example(example_lexer_syntax          ${BUCHAR_SRC_DIR}/examples/lexer/demo_lexer_syntax/main.cpp)
  target_link_libraries(example_lexer_syntax   PRIVATE lexer syntax)

  # Example: INI roundtrip for lexer specs
  buchar_example(example_lexer_specs_ini_roundtrip      ${BUCHAR_SRC_DIR}/examples/ini/01_lexer_specs_ini_roundtrip.cpp)
  target_link_libraries(example_lexer_specs_ini_roundtrip   PRIVATE buchar_lexer_ini)

endif()

# =============================
# (Optional) Install rules
# =============================
# include(GNUInstallDirs)
# install(TARGETS ast_core ast_engine lexer syntax
#         EXPORT bucharTargets
#         ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR})
# install(DIRECTORY ${BUCHAR_INCLUDE_DIR}/ DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})
