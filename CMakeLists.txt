# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

cmake_minimum_required(VERSION 3.20)

project(buchar
  VERSION 0.1
  DESCRIPTION "Buchar: lexer/syntax/AST core, examples, and CLI tools"
  LANGUAGES CXX)

set(CMAKE_VERBOSE_MAKEFILE ON)

# =============================
# LLVM (required for lowering/emit)
# =============================
# Disable DIA on MSVC (parity with Kaleidoscope example)
set(LLVM_USE_DIA_SDK OFF CACHE BOOL "" FORCE)

# Python3 — required for embed_templates.py (gen template embedding step)
find_package(Python3 REQUIRED COMPONENTS Interpreter)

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
  Passes
  # BitReader + Linker: BUCLE/RUNTIME-2 embeds each runtime fragment as bitcode
  # compiled from C at build time and links it into the module that declared one
  # of its symbols (bucle::runtime::linkRequiredRuntimeFragments). Chosen over
  # shipping a static archive so nothing travels beside the executable and
  # `bucle run` needs no link step.
  BitReader
  Linker
)

# ORC/LLJIT is isolated from ordinary artifact emission so only execution
# consumers acquire the additional JIT libraries.
llvm_map_components_to_libnames(llvm_libs_bucle_jit
  OrcJIT
  native
)

# =============================
# Build identity (BUCLE/REPRO-1)
# =============================
# Two facts a support or audit question asks of a binary that already exists:
# which version it claims to be, and which commit produced it. The version's
# major and minor are hand-set in project() above - this project carries no
# tags, so nothing derives them - and the commit is derived here, from the
# worktree being configured. The patch is derived too, since BUCHAR/INSTALL-9;
# see BUCLE_BUILD_VERSION below.
#
# Configure time rather than build time, and that is a trade rather than a
# convenience. A build-time stamp would relink every CLI on every build to
# re-read one string, and it would still be wrong for the case that matters:
# the maintainer commits after building, so a binary names its parent commit
# either way. Re-running `cmake --preset ...` before a release build records
# the commit being released, which is the moment the answer has to be right.
#
# `-dirty` is measured over tracked files only. An untracked file is the normal
# state of this tree - out/ alone holds generated products - so counting it
# would mark every build dirty and the marker would stop meaning anything.
# The build number is the third derived fact, added 2026-09-28 by an amendment
# to DG-REPRO-B. `git rev-list --count HEAD`: the commits reachable from what
# was built, which is a build number in the ordinary sense - two releases order
# by it without anyone reading a hash.
#
# Derived rather than stored, and that is the whole of why it is allowed here.
# A counter written into this file and bumped by a hook would dirty the
# worktree on every commit, need a commit of its own to record the bump, and
# conflict on one line at every merge. A count over the commit graph has none
# of that and keeps BUCLE/REPRO-1's property exactly: two worktrees at one
# commit compute the same number, so they still produce identical bytes.
#
# It counts from HEAD rather than from `main`, so it answers for the thing that
# was built. The consequence is that it is monotonic on the release line and
# NOT globally unique: a phase branch reads integration's count plus its own
# commits, and two parallel phase branches can report the same number. A
# release is cut from the release line, where the question has one answer.
#
# The release number is the fourth, added by BUCHAR/INSTALL-8 (DG-INSTALL-8-A,
# amending DG-REPRO-B again): how many distinct days carry a commit reachable
# from HEAD. It rises on the first commit of a new day and on no other, so it
# names the day's state of the release line where the build number names the
# commit. It is derived for the build number's reason and keeps the same
# property. The day is the committer date in the commit's own recorded zone
# (`--date=short`, not `short-local`): the machine's time zone must not decide
# it, or two worktrees at one commit could disagree.
set(BUCLE_BUILD_COMMIT "unknown")
set(BUCLE_BUILD_NUMBER "unknown")
set(BUCLE_BUILD_RELEASE "unknown")
find_package(Git QUIET)
# `.git` is a directory in a clone and a file in a worktree; EXISTS accepts both.
if(GIT_FOUND AND EXISTS "${CMAKE_SOURCE_DIR}/.git")
  execute_process(
    COMMAND "${GIT_EXECUTABLE}" rev-parse --short=10 HEAD
    WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
    OUTPUT_VARIABLE _bucle_head
    OUTPUT_STRIP_TRAILING_WHITESPACE
    ERROR_QUIET
    RESULT_VARIABLE _bucle_head_rc)
  if(_bucle_head_rc EQUAL 0 AND _bucle_head)
    set(BUCLE_BUILD_COMMIT "${_bucle_head}")
    execute_process(
      COMMAND "${GIT_EXECUTABLE}" rev-list --count HEAD
      WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
      OUTPUT_VARIABLE _bucle_count
      OUTPUT_STRIP_TRAILING_WHITESPACE
      ERROR_QUIET
      RESULT_VARIABLE _bucle_count_rc)
    if(_bucle_count_rc EQUAL 0 AND _bucle_count)
      set(BUCLE_BUILD_NUMBER "${_bucle_count}")
    endif()
    execute_process(
      COMMAND "${GIT_EXECUTABLE}" log --format=%cd --date=short HEAD
      WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
      OUTPUT_VARIABLE _bucle_days
      ERROR_QUIET
      RESULT_VARIABLE _bucle_days_rc)
    if(_bucle_days_rc EQUAL 0 AND _bucle_days)
      string(REGEX MATCHALL "[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]"
             _bucle_day_list "${_bucle_days}")
      list(REMOVE_DUPLICATES _bucle_day_list)
      list(LENGTH _bucle_day_list _bucle_day_count)
      if(_bucle_day_count GREATER 0)
        set(BUCLE_BUILD_RELEASE "${_bucle_day_count}")
      endif()
    endif()
    execute_process(
      COMMAND "${GIT_EXECUTABLE}" status --porcelain --untracked-files=no
      WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
      OUTPUT_VARIABLE _bucle_worktree_state
      OUTPUT_STRIP_TRAILING_WHITESPACE
      ERROR_QUIET)
    if(_bucle_worktree_state)
      set(BUCLE_BUILD_COMMIT "${BUCLE_BUILD_COMMIT}-dirty")
    endif()
  endif()
endif()

# The version every image, package, export and installer is named by, added by
# BUCHAR/INSTALL-9 (DG-INSTALL-9-A, amending DG-REPRO-B a third time):
# `<major>.<minor>.<release>`. Major and minor are project()'s, hand-set; the
# patch is the release number, so the version rises on the first commit of a
# new day and two worktrees at one commit still agree on it. Outside a Git
# worktree the release number is `unknown`, which no version field accepts, so
# the patch reads 0 there - a sentinel no release line reaches. It is the one
# name every consumer reads; PROJECT_VERSION is the hand-set half alone.
if(BUCLE_BUILD_RELEASE STREQUAL "unknown")
  set(_bucle_version_patch 0)
else()
  set(_bucle_version_patch "${BUCLE_BUILD_RELEASE}")
endif()
set(BUCLE_BUILD_VERSION
    "${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}.${_bucle_version_patch}")
# Windows' four-field file version, which Inno stamps on the installer: the
# version, then the build number in the field Windows reserves for one.
if(BUCLE_BUILD_NUMBER STREQUAL "unknown")
  set(BUCLE_BUILD_FILE_VERSION "${BUCLE_BUILD_VERSION}.0")
else()
  set(BUCLE_BUILD_FILE_VERSION "${BUCLE_BUILD_VERSION}.${BUCLE_BUILD_NUMBER}")
endif()

# Named separately so the template has one placeholder per fact rather than
# reaching into a package variable it does not own.
set(BUCLE_BUILD_LLVM_VERSION "${LLVM_PACKAGE_VERSION}")

message(STATUS
  "Build identity: ${PROJECT_NAME} ${BUCLE_BUILD_VERSION} "
  "(release ${BUCLE_BUILD_RELEASE}, build ${BUCLE_BUILD_NUMBER}, "
  "commit ${BUCLE_BUILD_COMMIT}, "
  "LLVM ${BUCLE_BUILD_LLVM_VERSION})")

# Its own translation unit, so a changed commit recompiles one small file
# rather than the compile engine registered beside it.
set(_BUCLE_BUILD_INFO_DIR "${CMAKE_BINARY_DIR}/gen/build_info")
set(_BUCLE_BUILD_INFO_SRC "${_BUCLE_BUILD_INFO_DIR}/build_info.cpp")
configure_file(
  "${CMAKE_SOURCE_DIR}/src/cli/cmd/build_info.cpp.in"
  "${_BUCLE_BUILD_INFO_SRC}"
  @ONLY)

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
set(BUCLE_ENABLED_LANGS "buchar;pascalli;bubas" CACHE STRING "Languages to enable (e.g. \"buchar;pascalli\")")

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

# BUCLE/TOOLCHAIN T4: the compiler is self-contained or it is not portable.
#
# `bucle.exe` plus the packaged target sysroot beside it is meant to be the
# whole product (concept 16.1, DG-TC-C). Without this the executables link the
# LLVM-MinGW C++ runtime dynamically - libc++.dll and libunwind.dll - and
# neither is packaged; they resolve only because the build toolchain's
# directory is on a developer's PATH. On a machine without that toolchain the
# compiler did not start at all, failing with STATUS_DLL_NOT_FOUND before
# reaching main and therefore without a diagnostic to read. That is invisible
# to every test on a developer machine, which is why it survived to T4 and why
# tests/runtime/check_clean_machine.py now refuses it.
#
# EXE_LINKER_FLAGS rather than add_link_options, so this reaches the
# executables and not the MODULE provider fixtures below, which are loaded by
# name at run time and have no such requirement. The UCRT itself is unaffected:
# it is an import library against the api-ms-win-crt-* API sets either way,
# which is what tests/runtime/check_program_target.py audits.
if(NOT MSVC)
  set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -static")
endif()

# BUCLE/TOOLCHAIN T4: UTF-8 is the process active code page.
#
# See src/platform/windows/bucle_utf8.manifest for what this closes and why it
# is a manifest rather than a conversion in main(). In one sentence: argv is
# ANSI and LLVM's file API requires UTF-8, and converting argv alone fixes the
# LLVM half while breaking the 37 narrow std::fstream sites that open files -
# measured, by doing exactly that and watching the output-path failure become a
# source-path failure. This changes what "narrow" means for the whole process,
# so every side agrees and no call site changes.
#
# Built by a custom command rather than enable_language(RC), for the reason the
# provider fixtures below are built by one rather than enable_language(C): a
# build-wide language set should not change for the sake of one resource. The
# presets already configure CMAKE_RC_COMPILER.
set(BUCLE_WIN_MANIFEST_OBJ "")
if(WIN32 AND CMAKE_RC_COMPILER)
  set(_BUCLE_WIN_RES_DIR "${BUCLE_SRC_DIR}/platform/windows")
  set(BUCLE_WIN_MANIFEST_OBJ
      "${CMAKE_CURRENT_BINARY_DIR}/gen/bucle_utf8_manifest.o")
  add_custom_command(
    OUTPUT  "${BUCLE_WIN_MANIFEST_OBJ}"
    COMMAND ${CMAKE_COMMAND} -E make_directory
            "${CMAKE_CURRENT_BINARY_DIR}/gen"
    COMMAND "${CMAKE_RC_COMPILER}"
            --include-dir "${_BUCLE_WIN_RES_DIR}"
            -O coff
            -i "${_BUCLE_WIN_RES_DIR}/bucle_utf8.rc"
            -o "${BUCLE_WIN_MANIFEST_OBJ}"
    DEPENDS "${_BUCLE_WIN_RES_DIR}/bucle_utf8.rc"
            "${_BUCLE_WIN_RES_DIR}/bucle_utf8.manifest"
    COMMENT "Compiling the UTF-8 active-code-page manifest resource"
    VERBATIM)
  add_custom_target(bucle_win_manifest
    DEPENDS "${BUCLE_WIN_MANIFEST_OBJ}")
  set_source_files_properties("${BUCLE_WIN_MANIFEST_OBJ}" PROPERTIES
    EXTERNAL_OBJECT TRUE
    GENERATED TRUE)
endif()

# Give one executable the manifest above. Every shipped CLI needs it: the
# encoding a path arrives in is a property of the process, so a cut CLI that
# went without would differ from `bucle` on exactly the paths this fixes.
function(bucle_add_win_manifest TARGET)
  if(BUCLE_WIN_MANIFEST_OBJ)
    target_sources(${TARGET} PRIVATE "${BUCLE_WIN_MANIFEST_OBJ}")
    add_dependencies(${TARGET} bucle_win_manifest)
  endif()
endfunction()

# BUCHAR/3-18 (DG-3-18-A): give one compiler executable an 8 MiB main-thread
# stack. The frontend, the semantic passes and lowering walk the AST
# recursively, and a list is a chain of NEXT links, so the depth grows with the
# element count: at the Windows default of 1 MB a literal of about 2200
# elements overflowed with no diagnostic, below `@table`'s own limit of 4096.
# 2 MB was measured to pass 4096; 8 MiB is what clang and rustc give their
# compile threads. A program `bucle run` JITs runs on this thread and so gets
# the same stack, while an emitted executable keeps the platform default.
function(bucle_add_compiler_stack TARGET)
  if(WIN32 AND NOT MSVC)
    target_link_options(${TARGET} PRIVATE "LINKER:--stack,8388608")
  endif()
endfunction()

# BUCHAR/INSTALL-7: give one executable its icons. RC_FILE is the target's own
# resource script, compiled by the same custom-command route as the manifest
# and for the same reason. It is a second resource object rather than an edit
# to bucle_utf8.rc because the manifest is shared and the icons are not:
# bucle.exe and buchar.exe show different marks. lld merges the two .rsrc
# sections into one resource tree - measured with the presets' toolchain, the
# manifest and every icon group surviving side by side - so neither script
# restates the other. The script names its .ico files bare; they resolve in
# graphics/icons/, the one place build_icons.ps1 writes them.
function(bucle_add_win_resource TARGET RC_FILE)
  if(NOT (WIN32 AND CMAKE_RC_COMPILER))
    return()
  endif()
  set(_obj "${CMAKE_CURRENT_BINARY_DIR}/gen/${TARGET}_resources.o")
  get_filename_component(_rc_dir "${RC_FILE}" DIRECTORY)
  file(GLOB _icons "${CMAKE_SOURCE_DIR}/graphics/icons/*.ico")
  add_custom_command(
    OUTPUT  "${_obj}"
    COMMAND ${CMAKE_COMMAND} -E make_directory
            "${CMAKE_CURRENT_BINARY_DIR}/gen"
    COMMAND "${CMAKE_RC_COMPILER}"
            --include-dir "${_rc_dir}"
            --include-dir "${CMAKE_SOURCE_DIR}/graphics/icons"
            -O coff
            -i "${RC_FILE}"
            -o "${_obj}"
    DEPENDS "${RC_FILE}" ${_icons}
    COMMENT "Compiling the Windows resources of ${TARGET}"
    VERBATIM)
  set_source_files_properties("${_obj}" PROPERTIES
    EXTERNAL_OBJECT TRUE
    GENERATED TRUE)
  target_sources(${TARGET} PRIVATE "${_obj}")
endfunction()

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
  ${BUCLE_SRC_DIR}/compiler/frontend/ast/ast_kernel.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/ast/ast_node_factory.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/ast/ast_node_print.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/ast/ast_computer.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/ast/ast_generic_node.cpp
)
target_include_directories(ast_core PUBLIC ${BUCLE_INCLUDE_DIR})
add_library(bucle::ast_core ALIAS ast_core)

# ---- ast_engine (assembler+computer) ----
add_library(ast_engine STATIC
  ${BUCLE_SRC_DIR}/compiler/frontend/ast/ast_assembler_ir.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/ast/ast_assembler_compiler.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/ast/ast_assembler_exec.cpp
)
target_include_directories(ast_engine PUBLIC ${BUCLE_INCLUDE_DIR})
target_link_libraries(ast_engine PUBLIC bucle::ast_core)
add_library(bucle::ast_engine ALIAS ast_engine)

# ---- lexer ----
add_library(lexer STATIC
  ${BUCLE_SRC_DIR}/compiler/frontend/lexer/lexer_config.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/lexer/lexer_engine.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/lexer/lexer_kernel.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/lexer/lexer_source_stack.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/lexer/lexer_specs_print.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/lexer/token_names.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/lexer/token_print.cpp
)
target_include_directories(lexer PUBLIC ${BUCLE_INCLUDE_DIR})
add_library(bucle::lexer ALIAS lexer)

# ---- syntax ----
add_library(syntax STATIC
  ${BUCLE_SRC_DIR}/compiler/frontend/syntax/syntax_kernel.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/syntax/syntax_parser.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/syntax/syntax_specs.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/syntax/terminal_catalog.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/syntax/catalog_to_lexerspec.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/syntax/lexerspec_export.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/syntax/predict_dispatch.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/syntax/lexer_directives.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/syntax/snippet_site.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/syntax/rule_depth.cpp
)
# third_party for <nlohmann/json.hpp>: a grammar's `#lexer` lines merge into a
# JSON lexer specification (CLI/BUCLE-LAB-1).
target_include_directories(syntax PUBLIC ${BUCLE_INCLUDE_DIR} ${PROJECT_SOURCE_DIR}/third_party)
add_library(bucle::syntax ALIAS syntax)

# ---- gen template embedding ----
# Collects all .tpl files so CMake can track them as dependencies.
file(GLOB_RECURSE _GEN_TPL_FILES CONFIGURE_DEPENDS "${CMAKE_SOURCE_DIR}/src/gen/templates/*.tpl")

set(_EMBEDDED_TEMPLATES_HPP "${CMAKE_CURRENT_BINARY_DIR}/gen/embedded_templates.hpp")

add_custom_command(
  OUTPUT  "${_EMBEDDED_TEMPLATES_HPP}"
  COMMAND ${Python3_EXECUTABLE}
          "${CMAKE_SOURCE_DIR}/src/gen/embed_templates.py"
          "${CMAKE_SOURCE_DIR}/src/gen/templates"
          "${_EMBEDDED_TEMPLATES_HPP}"
  DEPENDS ${_GEN_TPL_FILES}
          "${CMAKE_SOURCE_DIR}/src/gen/embed_templates.py"
  COMMENT "Embedding gen templates -> embedded_templates.hpp"
)
add_custom_target(bucle_gen_templates DEPENDS "${_EMBEDDED_TEMPLATES_HPP}")

# ---- runtime ABI headers (BUCLE/RUNTIME-0) ----
# The *_abi.json descriptions are the single source of truth for every runtime
# symbol's signature. They generate two headers per owner: the C declarations a
# runtime fragment source includes, and the LLVM FunctionType/declaration
# helpers lowering uses. Generating both is DG-RT-C; doing it here rather than
# through `bucle gen` is DG-RT-E - `bucle gen` requires --language, and the
# BUCLE core description has neither a manifest nor a language key.
set(_RUNTIME_ABI_JSON
  "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/bucle_abi.json"
  "${CMAKE_SOURCE_DIR}/languages/buchar/runtime/buchar_abi.json"
  "${CMAKE_SOURCE_DIR}/languages/pascalli/runtime/pascalli_abi.json"
  "${CMAKE_SOURCE_DIR}/languages/bubas/runtime/bubas_abi.json"
)
set(_RUNTIME_ABI_DIR "${CMAKE_CURRENT_BINARY_DIR}/gen/runtime_abi")
set(_RUNTIME_ABI_STAMP "${_RUNTIME_ABI_DIR}/.stamp")

add_custom_command(
  OUTPUT  "${_RUNTIME_ABI_STAMP}"
  COMMAND ${CMAKE_COMMAND} -E make_directory "${_RUNTIME_ABI_DIR}"
  COMMAND ${Python3_EXECUTABLE}
          "${CMAKE_SOURCE_DIR}/src/gen/gen_runtime_abi.py"
          "${_RUNTIME_ABI_DIR}"
          ${_RUNTIME_ABI_JSON}
  COMMAND ${CMAKE_COMMAND} -E touch "${_RUNTIME_ABI_STAMP}"
  DEPENDS ${_RUNTIME_ABI_JSON}
          "${CMAKE_SOURCE_DIR}/src/gen/gen_runtime_abi.py"
  COMMENT "Generating runtime ABI headers -> gen/runtime_abi"
  VERBATIM
)
add_custom_target(bucle_runtime_abi DEPENDS "${_RUNTIME_ABI_STAMP}")

# ---- fmt core library ----
add_library(bucle_fmt STATIC
  ${BUCLE_SRC_DIR}/fmt/fmt_opcode.cpp
  ${BUCLE_SRC_DIR}/fmt/fmt_context.cpp
  ${BUCLE_SRC_DIR}/fmt/comment_map.cpp
  ${BUCLE_SRC_DIR}/fmt/fmt_package.cpp
  ${BUCLE_SRC_DIR}/fmt/fmt_validator.cpp
  ${BUCLE_SRC_DIR}/fmt/fmt_registry.cpp
)
target_include_directories(bucle_fmt PUBLIC ${BUCLE_INCLUDE_DIR})
target_include_directories(bucle_fmt PUBLIC ${PROJECT_SOURCE_DIR}/third_party)
target_link_libraries(bucle_fmt PUBLIC bucle::lexer bucle::ast_core bucle_utils)
add_library(bucle::fmt ALIAS bucle_fmt)

# ---- gen (cppgen tooling) ----
add_library(bucle_cppgen STATIC
  ${BUCLE_SRC_DIR}/gen/tpl_render.cpp
  ${BUCLE_SRC_DIR}/gen/gen_common.cpp
  ${BUCLE_SRC_DIR}/gen/emit_lower_package.cpp
  ${BUCLE_SRC_DIR}/gen/emit_fmt_package.cpp
  ${BUCLE_SRC_DIR}/gen/emit_ast_nodes.cpp
  ${BUCLE_SRC_DIR}/gen/emit_lexer_spec.cpp
  ${BUCLE_SRC_DIR}/gen/emit_code_parser.cpp
  ${BUCLE_SRC_DIR}/gen/emit_parser_rules.cpp
  ${BUCLE_SRC_DIR}/gen/emit_sem_passes.cpp
  ${BUCLE_SRC_DIR}/gen/emit_init_wiring.cpp
  ${BUCLE_SRC_DIR}/gen/emit_tools.cpp
  ${BUCLE_SRC_DIR}/gen/parser_ir.cpp
  ${BUCLE_SRC_DIR}/gen/parser_ir_dump.cpp
)
target_include_directories(bucle_cppgen PUBLIC ${BUCLE_INCLUDE_DIR})
target_include_directories(bucle_cppgen PUBLIC ${PROJECT_SOURCE_DIR}/third_party)
target_include_directories(bucle_cppgen PUBLIC "${CMAKE_CURRENT_BINARY_DIR}/gen")
target_link_libraries(bucle_cppgen PUBLIC bucle::lexer bucle::syntax bucle_utils bucle_lower bucle::fmt)
add_dependencies(bucle_cppgen bucle_gen_templates)

# ---- parser (dynamic CodeParser runtime) ----
add_library(parser STATIC
  ${BUCLE_SRC_DIR}/compiler/frontend/parser/code_parser.cpp
  ${BUCLE_SRC_DIR}/compiler/frontend/parser/lexer_presets.cpp
)
target_include_directories(parser PUBLIC ${BUCLE_INCLUDE_DIR} ${PROJECT_SOURCE_DIR}/third_party)
target_link_libraries(parser PUBLIC bucle::lexer bucle::syntax bucle::ast_engine)
add_library(bucle::parser ALIAS parser)

# ---- core registry ----
add_library(bucle_lang_registry
  src/compiler/frontend/lang/provider_registry.cpp
  src/compiler/frontend/lang/language_init.cpp
  src/compiler/frontend/lang/provider.cpp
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
  ${BUCLE_SRC_DIR}/compiler/frontend/lexer/lexer_specs_ini.cpp
)
target_include_directories(bucle_lexer_ini PUBLIC ${BUCLE_INCLUDE_DIR})
target_link_libraries(bucle_lexer_ini PUBLIC bucle_ini_wrapper)

# ---- the version statement every binary makes ----
# The second subcommand with no language dimension, on the terms of `licence`
# below (BUCLE/REPRO-1), plus the configure-time facts it states. Its own
# library because it links no LLVM, so a tool that carries no compiler -
# `bglab` (CLI/BUCLE-LAB-1, DG-BUCLE-LAB-1-D) - registers the same factory.
add_library(bucle_cli_version STATIC
  src/cli/cmd/version_command.cpp
  "${_BUCLE_BUILD_INFO_SRC}"
)
target_include_directories(bucle_cli_version PUBLIC ${BUCLE_INCLUDE_DIR})

# ---- shared CLI engines ----
add_library(bucle_cli_cmd_engines
  src/cli/cmd/lex_engine.cpp
  src/cli/cmd/parse_engine.cpp
  src/cli/cmd/compile_engine.cpp
  src/cli/cmd/run_engine.cpp
  src/cli/cmd/fmt_engine.cpp
  # Not an engine, but the one subcommand with no language dimension:
  # the fused CLI and every cut CLI register this same factory so the
  # licensing statement cannot differ between them (OTHER/LICENCE-5).
  src/cli/cmd/licence_command.cpp
  # A second, for the cut CLIs whose manifest asks for it: the installed page
  # a diagnostic code names (DOCS/WEB-13).
  src/cli/cmd/explain_command.cpp
)
target_include_directories(bucle_cli_cmd_engines PUBLIC ${BUCLE_INCLUDE_DIR})
target_link_libraries(bucle_cli_cmd_engines
  PUBLIC
    bucle_cli_version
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
    bucle::fmt
)

# ---- lowering ops (shared opcode implementations; used by interpreter + hardcoded path) ----
add_library(bucle_lower_ops STATIC
  ${BUCLE_SRC_DIR}/compiler/lowering/ops/lower_ops.cpp
)
target_include_directories(bucle_lower_ops PUBLIC ${BUCLE_INCLUDE_DIR})
target_link_libraries(bucle_lower_ops PUBLIC bucle::ast_core bucle_bir bucle_sem)
add_library(bucle::lower_ops ALIAS bucle_lower_ops)

# ---- dyn-lower (dynamic lowering interpreter) ----
add_library(bucle_lower STATIC
  ${BUCLE_SRC_DIR}/compiler/dyn-lower/package.cpp
  ${BUCLE_SRC_DIR}/compiler/dyn-lower/validator.cpp
  ${BUCLE_SRC_DIR}/compiler/dyn-lower/execution.cpp
  ${BUCLE_SRC_DIR}/compiler/dyn-lower/interpreter.cpp
)
target_include_directories(bucle_lower PUBLIC ${BUCLE_INCLUDE_DIR})
target_include_directories(bucle_lower PUBLIC ${PROJECT_SOURCE_DIR}/third_party)
target_link_libraries(bucle_lower PUBLIC bucle::ast_core bucle::lower_ops)
add_library(bucle::lower ALIAS bucle_lower)

# ---- semantic analysis core (includes shared opcode implementations) ----
add_library(bucle_sem STATIC
  ${BUCLE_SRC_DIR}/compiler/sem/context.cpp
  ${BUCLE_SRC_DIR}/compiler/sem/diagnostic_codes.cpp
  ${BUCLE_SRC_DIR}/compiler/sem/execution.cpp
  ${BUCLE_SRC_DIR}/compiler/sem/helpers.cpp
  ${BUCLE_SRC_DIR}/compiler/sem/hook_registry.cpp
  ${BUCLE_SRC_DIR}/compiler/sem/interpreter.cpp
  ${BUCLE_SRC_DIR}/compiler/sem/names.cpp
  ${BUCLE_SRC_DIR}/compiler/sem/numeric_domain.cpp
  ${BUCLE_SRC_DIR}/compiler/sem/package.cpp
  ${BUCLE_SRC_DIR}/compiler/sem/printer.cpp
  ${BUCLE_SRC_DIR}/compiler/sem/type_spelling.cpp
  ${BUCLE_SRC_DIR}/compiler/sem/validator.cpp
  ${BUCLE_SRC_DIR}/compiler/sem/ops/sem_ops.cpp
)
target_include_directories(bucle_sem PUBLIC ${BUCLE_INCLUDE_DIR})
target_include_directories(bucle_sem PUBLIC ${PROJECT_SOURCE_DIR}/third_party)
target_link_libraries(bucle_sem PUBLIC bucle::ast_core)
add_library(bucle::sem ALIAS bucle_sem)

# ---- runtime helpers ----
add_library(bucle_runtime STATIC
  ${BUCLE_SRC_DIR}/compiler/backend/runtime/llvm_runtime.cpp
  ${BUCLE_SRC_DIR}/compiler/backend/runtime/runtime_fragment.cpp
  ${BUCLE_SRC_DIR}/compiler/backend/runtime/runtime_module.cpp
)
target_include_directories(bucle_runtime PUBLIC ${BUCLE_INCLUDE_DIR} ${LLVM_INCLUDE_DIRS})
target_link_libraries(bucle_runtime PUBLIC ${llvm_libs_bucle})
# BUCLE/RUNTIME-15-LIBM: bucle_libm is defined with the fragments below; the
# runtime carries it so every binary that compiles a program can fold with it.
target_link_libraries(bucle_runtime PUBLIC bucle_libm)

# ---- HEAPTRC Tier B native runtime ----
# NOT linked into the compiler: this archive is linked into a *target program*
# only when it is built with `--heaptrc-trace`. Built as a STATIC library (lld
# pulls the referenced record/forget/report/register symbols on demand) and
# copied next to the CLI executables so the compile engine can locate it relative
# to its own exe and add it to the program link line.
add_library(bucle_heaptrc_rt STATIC
  ${BUCLE_SRC_DIR}/compiler/backend/runtime/bucle_heaptrc_rt.cpp
)
add_custom_command(TARGET bucle_heaptrc_rt POST_BUILD
  COMMAND ${CMAKE_COMMAND} -E copy_if_different
          $<TARGET_FILE:bucle_heaptrc_rt>
          ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/bucle_heaptrc_rt.lib
  VERBATIM
)

# ---- runtime fragments (BUCLE/RUNTIME-2) ----
# A runtime fragment is one C translation unit compiled to LLVM bitcode here and
# embedded in the compiler as a byte array; bucle::runtime links it into a module
# that has declared one of the symbols it provides. Nothing extra ships next to
# the executable, and `bucle run` works unchanged because the definitions are
# simply present in the module rather than supplied by a link step.
#
# clang (not clang-cl) is required for -emit-llvm; it sits in the same bin
# directory as the clang-cl the presets select, so it is derived rather than
# separately configured.
get_filename_component(_BUCLE_CLANG_DIR "${CMAKE_C_COMPILER}" DIRECTORY)
set(_BUCLE_CLANG "${_BUCLE_CLANG_DIR}/clang${CMAKE_EXECUTABLE_SUFFIX}")
# BUCLE/RUNTIME-15-LIBM: the C++ fragment's driver, and the linker that joins
# its units into one bitcode. Both sit beside clang and are derived the same way.
set(_BUCLE_CLANGXX "${_BUCLE_CLANG_DIR}/clang++${CMAKE_EXECUTABLE_SUFFIX}")
set(_BUCLE_LLVM_LINK "${_BUCLE_CLANG_DIR}/llvm-link${CMAKE_EXECUTABLE_SUFFIX}")

set(_BUCLE_FRAGMENT_DIR "${CMAKE_CURRENT_BINARY_DIR}/gen/runtime_fragments")
set(_BUCLE_FRAGMENT_PLATFORM_DIR
    "${BUCLE_SRC_DIR}/compiler/backend/runtime/fragments")

# bucle_add_runtime_fragment(<name> SOURCE <file.c> SYMBOL <ident> NAMESPACE <ns>
#                            [TARGET <arch>])
#
# Emits <name>.bc and embedded_<name>.hpp into ${_BUCLE_FRAGMENT_DIR} and defines
# the target bucle_fragment_<name>. The consumer adds ${_BUCLE_FRAGMENT_DIR} to
# its include path, includes embedded_<name>.hpp, and registers the fragment with
# registerRuntimeFragment.
#
# The .bc files share one directory on purpose: tests/runtime/ reads them there
# to enumerate what the fragments leave undefined.
#
# The compile flags are the mechanism's contract, not a per-fragment preference:
#   -O2                   fragments are optimized once, here, rather than in
#                         every program that links them.
#   -fno-math-errno       lets __builtin_sqrt lower to the sqrtsd intrinsic
#                         instead of a libm call; no fragment reads errno.
#   -fno-builtin-printf   the emitted CRT surface must be exactly what
#   -fno-builtin-pow      bucle_rt_platform.h declares. Without them clang
#   -fno-builtin-round    rewrites printf into putchar, pow into the llvm.pow
#   (and the thirteen     intrinsic and round into llvm.round, so the surface
#    math names below)    stops being readable from the bitcode and stops
#                         matching what jit.cpp resolves by hand. One exclusion
#                         per declared entry point clang would otherwise rewrite
#                         into a different symbol, each one measured on the
#                         emitted bitcode rather than assumed - memcmp and
#                         strstr need none on this target. -fno-builtin
#                         wholesale is not used because it also stops memset
#                         being recognized and measurably pessimizes the
#                         numerical kernels.
#
#   -ffp-contract=off     BUCLE/RUNTIME-7 (7-J). Clang's default is
#   -fwrapv               FP_CONTRACT ON, so a fragment fuses a multiply and an
#                         add into one rounding while generated IRBuilder code,
#                         which carries no fast-math flag, never does. The two
#                         sides then disagree about the arithmetic of the same
#                         expression - 7-G measured that disagreement and could
#                         not resolve it, because no fused kernel reproduces
#                         both of the two spellings it replaced. Turning
#                         contraction off makes all three agree instead:
#                         axpby_into, copy_into-then-axpy and
#                         scale_into-then-axpy round the product separately and
#                         then add, exactly as the language's own loop does.
#                         Measured cost on the numerical fragment, interleaved,
#                         best of five, three rounds, in cache and out: none -
#                         dot is bound on its reduction dependency chain and
#                         axpy and matmul on load/store, so the 116 fmuladd
#                         calls this removes were never the limit.
#
#                         -fwrapv states the same agreement for the integers.
#                         Generated arithmetic carries no nsw/nuw, so overflow
#                         is two's-complement wraparound; C leaves signed
#                         overflow undefined, so without this flag a fragment
#                         may assume what a generated body may not. Measured on
#                         the emitted bitcode: <4 x double> count unchanged and
#                         under a dozen IR lines moved across three fragments.
#
#                         Both are properties of the mechanism rather than of a
#                         fragment: a runtime symbol must mean the same thing
#                         whichever side authored it, so there is no fragment
#                         that should opt out.
#
#                         BUCLE/RUNTIME-7 (7-I) adds thirteen of them at once,
#                         for bucle_math_rt.c's doors. Measured on the emitted
#                         bitcode: sin, cos, tan, asin, acos, atan, exp, log,
#                         log10, floor and ceil are each rewritten into the llvm
#                         intrinsic of the same name, and every one of those
#                         lowers back to a libcall at the generic baseline - so
#                         without the exclusion the fragment CALLS the CRT while
#                         its bitcode names only an intrinsic, which is exactly
#                         the state --check-runtime-fragments cannot enumerate.
#                         fmin and fmax are excluded for a second reason:
#                         llvm.minnum IS instructions on SSE2, but clang stamps
#                         the call `nsz`, and this slice moves no arithmetic.
#                         expm1 and log1p have no intrinsic and need none, which
#                         is why the list is thirteen rather than fifteen.
#
# BUCLE/RUNTIME-7 (7-H) resolves DG-RT-G and adds TARGET, the one flag that is a
# per-fragment property rather than a property of the mechanism. Without it a
# fragment compiles for the generic baseline, so clang's vectorizer freezes the
# loop width at 128 bits inside the bitcode; the target attributes RUNTIME-3A
# strips at link time let the backend re-encode that with VEX and FMA, which is
# why the shipped kernel emits vfmadd213pd, but nothing widens it afterwards.
# The width is chosen here or not at all.
#
# BUCLE/OPT-3 (DG-OPT-3-A) makes that last sentence core's to keep. Since
# BUCLE/OPT-2 the program's middle end tunes for the program CPU, and it took a
# loop clang kept scalar as a fresh candidate - and unrolled again one clang had
# unrolled already. freezeFragmentLoopDecisions in runtime_fragment.cpp marks
# every fragment loop at link time with the vectorization and runtime-unroll
# decision clang took here, so the middle end takes neither a second time and
# `--cpu native` widens no fragment loop. Widening one is this flag's job. The
# SLP vectorizer reads no loop marking and is kept (DG-OPT-4-A).
#
#   TARGET <arch>         passed to clang as -march=<arch>. Numerical fragments
#                         pass x86-64-v3; collection, string, scalar and
#                         structural fragments take the portable default,
#                         because a loop that does not vectorize gains nothing
#                         from a wider one and a scalar door gains nothing at
#                         all.
#
#   PRIVATE_HEADERS <dir> DG-LA4-A. The directory holding the one header a
#                         language may share among its OWN fragments,
#                         languages/<lang>/runtime/<lang>_rt_shared.h. LA4's
#                         include allowlist over-blocked exactly one case - two
#                         fragments of one language needing to agree on that
#                         language's own struct, about which no BUCLE header has
#                         an opinion - and BUCHAR/7-2C paid for the block by
#                         keeping a 1300-line fragment and writing a worktree
#                         scheduling rule into its roadmap.
#
#                         Per fragment rather than global, and that is the
#                         point: an include path naming one language's directory
#                         is what makes "never included across languages" a
#                         build fact. What the header may contain is audited by
#                         tests/runtime/check_runtime_fragments.py, which
#                         rejects an include outside the BUCLE-owned set, a CRT
#                         or bucle_* declaration, and a type name a BUCLE header
#                         already defines.
#
#   PROVIDER_HEADERS <dir> BUCHAR/7-2D, and DG-LA4-A's precedent applied a second
#                         time to a case its author did not have. The directory
#                         holding a language's PUBLIC provider ABI headers,
#                         languages/<lang>/providers/, which are the frozen
#                         contract a third-party adapter compiles against.
#
#                         The registry fragment has to read the layout of the
#                         table an adapter fills in, and the only alternative to
#                         including that file is a host-side copy of it - two
#                         statements of one layout, with no mechanism to keep
#                         them equal and a miscomputation rather than a link
#                         error when they drift. That is precisely what
#                         DG-LA4-A's limit 3 exists to prevent, one level out
#                         where the audit could not see it.
#
#                         LA4's purpose survives untouched: such a header
#                         restates no CRT, platform, ARC, string or allocation
#                         convention, is self-contained over the freestanding C
#                         headers, and declares no symbol at all - only types and
#                         function-pointer typedefs, so there is nothing in it to
#                         link against. check_runtime_fragments.py audits each of
#                         those, and per fragment rather than global keeps
#                         "never included across languages" a build fact here too.
#
#   A C++ SOURCE          BUCLE/RUNTIME-15-LIBM (DG-7-23-B). A SOURCE ending in
#                         .cpp compiles with clang++ as C++17 with
#                         -fno-exceptions -fno-rtti -nostdinc++, and every flag
#                         above unchanged. The fragment contract does not move:
#                         extern "C" entry points described by an ABI JSON,
#                         nothing reached outside the stated surface - and
#                         -nostdinc++ makes "no C++ standard library" a build
#                         fact, since no libc++ header can be found. It exists
#                         for one fragment, bucle_libm_rt, because LLVM libc is
#                         templated C++ and a C translation would drift from the
#                         upstream it was taken from. A second C++ fragment, or
#                         one that needs the C++ standard library, is a new gate.
#
#   UNITS <src...>        Further translation units linked into the SAME
#   UNIT_NAMESPACE <m>    bitcode with llvm-link. LLVM libc's src/math/generic/
#   INCLUDES <dir...>     sources define file-scope tables under shared names,
#   FORCE_INCLUDE <h>     so three of them cannot be one translation unit. Each
#                         unit is compiled with -D<m>=<name>_<stem>, a namespace
#                         of its own, and SOURCE with -D<m>=<name>; that is what
#                         keeps every symbol the units define distinct, so no
#                         name in the linked bitcode is one llvm-link had to
#                         invent. That matters past the build: a table whose
#                         address the code takes is runtime state to RUNTIME-14,
#                         owned by program_runtime.obj and bound by name, and
#                         buildProgramRuntimeModule refuses a `name.N` it cannot
#                         bind. The units are linked with --internalize, so the
#                         bitcode exports SOURCE's symbols and nothing a unit
#                         defined. INCLUDES adds include roots (the vendored
#                         tree) and FORCE_INCLUDE one header every translation
#                         unit reads first (its configuration). The unit .bc
#                         files go to a subdirectory: this directory's *.bc are
#                         read by tests/runtime as whole fragments.
#
# Raising a fragment's target does NOT mean preserving its target-cpu and
# target-features attributes past the link - the thing the stripper's own
# comment calls "a decision, not a default". The decision is to keep stripping,
# for two independent reasons. Preserving them would cap the backend at the
# named architecture where the module's target machine is the host CPU, and it
# would restore exactly the inliner refusal ("a callee's target features must be
# a subset of the caller's") that RUNTIME-3A removed. Stripping is safe here
# because a raised -march changes what the vectorizer CHOOSES and not what the
# IR is expressible in: the emitted bitcode carries wider <4 x double>
# operations and no x86 target intrinsic at all, so a backend without AVX2
# legalizes it into narrower pairs and stays correct.

function(bucle_add_runtime_fragment NAME)
  cmake_parse_arguments(_FRAG ""
    "SOURCE;SYMBOL;NAMESPACE;TARGET;PRIVATE_HEADERS;PROVIDER_HEADERS;UNIT_NAMESPACE;FORCE_INCLUDE"
    "UNITS;INCLUDES" ${ARGN})
  if(NOT _FRAG_SOURCE OR NOT _FRAG_SYMBOL OR NOT _FRAG_NAMESPACE)
    message(FATAL_ERROR
            "bucle_add_runtime_fragment(${NAME}): SOURCE, SYMBOL and NAMESPACE are required")
  endif()

  set(_march "")
  if(_FRAG_TARGET)
    set(_march "-march=${_FRAG_TARGET}")
  endif()

  # DG-LA4-A. One directory, holding the ONE header a language may share among
  # its own fragments. It is passed per fragment rather than added for every
  # fragment of every language on purpose: the include path is what makes
  # "never included across languages" a build fact instead of a convention, and
  # tests/runtime/check_runtime_fragments.py audits the header itself.
  set(_private_include "")
  if(_FRAG_PRIVATE_HEADERS)
    set(_private_include -I "${_FRAG_PRIVATE_HEADERS}")
  endif()

  # BUCHAR/7-2D. The public provider ABI directory, on the same per-fragment
  # terms and for the same reason: only the fragment that negotiates with an
  # adapter needs the contract that adapter compiles against.
  set(_provider_include "")
  if(_FRAG_PROVIDER_HEADERS)
    set(_provider_include -I "${_FRAG_PROVIDER_HEADERS}")
  endif()

  # Both extra include roots are also rebuild inputs. The BUCLE-owned headers
  # are listed one by one in DEPENDS below; these two are globbed at configure
  # time, which is the right trade for directories holding a handful of files
  # that are added by a phase rather than by a build.
  set(_private_depends "")
  if(_FRAG_PRIVATE_HEADERS)
    file(GLOB _private_depends "${_FRAG_PRIVATE_HEADERS}/*.h")
  endif()
  set(_provider_depends "")
  if(_FRAG_PROVIDER_HEADERS)
    file(GLOB _provider_depends "${_FRAG_PROVIDER_HEADERS}/*.h")
  endif()

  # BUCLE/REPRO-1. A fragment's bitcode is embedded in the compiler, so every
  # absolute path clang records in it is shipped inside buchar.exe. Measured
  # before the remedy: 52 occurrences of this worktree's location in
  # buchar.exe, 62 in bucle.exe, two per fragment and nothing else - so two
  # builds from two worktrees differed, and a distributed binary stated the
  # maintainer's directory layout.
  #
  # The two are recorded by different mechanisms and neither flag closes both.
  #
  #   the module's `source_filename` is the input path exactly as it was
  #   spelled on the command line, and no flag rewrites it - so the source is
  #   passed relative and the command runs at the repository root.
  #
  #   a `!DIFile(filename:, directory:)`, which clang emits even here at
  #   `emissionKind: NoDebug`, carries the source path and the compilation
  #   working directory - and those -ffile-prefix-map rewrites, the working
  #   directory included, so the map is what makes the relative spelling above
  #   survive into the metadata rather than being re-absolutised.
  #
  # Mapping to `.` rather than to a synthetic root keeps the remaining string a
  # path a reader can follow from a checkout. -ffile-prefix-map implies
  # -fmacro-prefix-map, which is harmless and correct here: no fragment uses
  # __FILE__, and one that starts to should report its repository-relative name
  # for the same reason.
  file(RELATIVE_PATH _frag_rel_source "${CMAKE_SOURCE_DIR}" "${_FRAG_SOURCE}")
  if(_frag_rel_source MATCHES "^\\.\\." OR IS_ABSOLUTE "${_frag_rel_source}")
    message(FATAL_ERROR
            "bucle_add_runtime_fragment(${NAME}): SOURCE must live inside the "
            "repository, or its path cannot be made relative and would reach "
            "the compiler binary verbatim: ${_FRAG_SOURCE}")
  endif()

  set(_bc  "${_BUCLE_FRAGMENT_DIR}/${NAME}.bc")
  set(_hpp "${_BUCLE_FRAGMENT_DIR}/embedded_${NAME}.hpp")

  # BUCLE/RUNTIME-15-LIBM. The language of SOURCE chooses the driver and the
  # standard; every other flag below is the mechanism's and is shared.
  if(_FRAG_SOURCE MATCHES "\\.cpp$")
    set(_driver "${_BUCLE_CLANGXX}")
    set(_language -std=c++17 -fno-exceptions -fno-rtti -nostdinc++)
  else()
    set(_driver "${_BUCLE_CLANG}")
    set(_language -std=c17)
  endif()

  set(_extra_include "")
  set(_extra_depends "")
  foreach(_dir IN LISTS _FRAG_INCLUDES)
    list(APPEND _extra_include -I "${_dir}")
    file(GLOB_RECURSE _dir_headers "${_dir}/*.h")
    list(APPEND _extra_depends ${_dir_headers})
  endforeach()
  set(_force_include "")
  if(_FRAG_FORCE_INCLUDE)
    set(_force_include -include "${_FRAG_FORCE_INCLUDE}")
    list(APPEND _extra_depends "${_FRAG_FORCE_INCLUDE}")
  endif()

  set(_flags
      ${_language} -O2 -fno-math-errno
      -ffp-contract=off -fwrapv
      -fno-builtin-printf -fno-builtin-pow -fno-builtin-round
      -fno-builtin-fopen -fno-builtin-fread -fno-builtin-fwrite
      -fno-builtin-sin -fno-builtin-cos -fno-builtin-tan
      -fno-builtin-asin -fno-builtin-acos -fno-builtin-atan
      -fno-builtin-exp -fno-builtin-log -fno-builtin-log10
      -fno-builtin-floor -fno-builtin-ceil
      -fno-builtin-fmin -fno-builtin-fmax
      -ffile-prefix-map=${CMAKE_SOURCE_DIR}=.
      ${_march}
      -I "${_BUCLE_FRAGMENT_PLATFORM_DIR}"
      -I "${_RUNTIME_ABI_DIR}"
      ${_private_include}
      ${_provider_include}
      ${_extra_include}
      ${_force_include})

  if(NOT _FRAG_UNITS)
    set(_compile
        COMMAND "${_driver}" ${_flags}
                -emit-llvm -c "${_frag_rel_source}" -o "${_bc}")
  else()
    if(NOT _FRAG_UNIT_NAMESPACE)
      message(FATAL_ERROR
              "bucle_add_runtime_fragment(${NAME}): UNITS needs UNIT_NAMESPACE, "
              "or two units' file-scope names collide in the linked bitcode")
    endif()
    # Main source first: llvm-link internalizes only what it links INTO the
    # first module, so SOURCE's entry points stay the bitcode's exports.
    set(_unit_dir "${_BUCLE_FRAGMENT_DIR}/units/${NAME}")
    set(_main_bc "${_unit_dir}/${NAME}.bc")
    set(_unit_bcs "")
    set(_compile
        COMMAND ${CMAKE_COMMAND} -E make_directory "${_unit_dir}"
        COMMAND "${_driver}" ${_flags} "-D${_FRAG_UNIT_NAMESPACE}=${NAME}"
                -emit-llvm -c "${_frag_rel_source}" -o "${_main_bc}")
    foreach(_unit IN LISTS _FRAG_UNITS)
      file(RELATIVE_PATH _unit_rel "${CMAKE_SOURCE_DIR}" "${_unit}")
      if(_unit_rel MATCHES "^\\.\\." OR IS_ABSOLUTE "${_unit_rel}")
        message(FATAL_ERROR
                "bucle_add_runtime_fragment(${NAME}): UNIT must live inside the "
                "repository, for SOURCE's reason: ${_unit}")
      endif()
      get_filename_component(_stem "${_unit}" NAME_WE)
      set(_unit_bc "${_unit_dir}/${_stem}.bc")
      list(APPEND _compile
           COMMAND "${_driver}" ${_flags}
                   "-D${_FRAG_UNIT_NAMESPACE}=${NAME}_${_stem}"
                   -emit-llvm -c "${_unit_rel}" -o "${_unit_bc}")
      list(APPEND _unit_bcs "${_unit_bc}")
    endforeach()
    list(APPEND _compile
         COMMAND "${_BUCLE_LLVM_LINK}" "${_main_bc}" --internalize ${_unit_bcs}
                 -o "${_bc}")
  endif()

  add_custom_command(
    OUTPUT  "${_bc}"
    COMMAND ${CMAKE_COMMAND} -E make_directory "${_BUCLE_FRAGMENT_DIR}"
    ${_compile}
    # The repository root, so the relative source above resolves and so the
    # compilation directory -ffile-prefix-map rewrites is one the map covers.
    WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
    DEPENDS "${_FRAG_SOURCE}"
            "${_BUCLE_FRAGMENT_PLATFORM_DIR}/bucle_rt_platform.h"
            "${_BUCLE_FRAGMENT_PLATFORM_DIR}/bucle_rt_arc.h"
            "${_BUCLE_FRAGMENT_PLATFORM_DIR}/bucle_rt_string.h"
            "${_BUCLE_FRAGMENT_PLATFORM_DIR}/bucle_rt_status.h"
            "${_BUCLE_FRAGMENT_PLATFORM_DIR}/bucle_rt_workspace.h"
            "${_BUCLE_FRAGMENT_PLATFORM_DIR}/bucle_rt_alloc.h"
            ${_private_depends}
            ${_provider_depends}
            ${_extra_depends}
            "${_RUNTIME_ABI_STAMP}"
    COMMENT "Compiling runtime fragment ${NAME} -> bitcode"
    VERBATIM
  )
  add_custom_command(
    OUTPUT  "${_hpp}"
    COMMAND ${Python3_EXECUTABLE}
            "${CMAKE_SOURCE_DIR}/src/gen/embed_bitcode.py"
            "${_bc}" "${_hpp}" "${_FRAG_SYMBOL}" "${_FRAG_NAMESPACE}"
    DEPENDS "${_bc}" "${CMAKE_SOURCE_DIR}/src/gen/embed_bitcode.py"
    COMMENT "Embedding runtime fragment ${NAME} -> embedded_${NAME}.hpp"
    VERBATIM
  )
  add_custom_target(bucle_fragment_${NAME} DEPENDS "${_hpp}")
endfunction()

# BUCLE/RUNTIME-4 - BUCLE's own string algorithms. The first fragment owned by
# no language: fifteen byte-manipulation functions over the two layouts in
# bucle_rt_string.h, reaching a language's ARC string only through the
# five-symbol adapter protocol that language defines. It replaces
# fixed_string_runtime.cpp, which emitted the same algorithms twice under two
# name vocabularies supplied by two lowering JSON tables.
bucle_add_runtime_fragment(bucle_string_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_string_rt.c"
  SYMBOL    "kBucleStringRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCLE/RUNTIME-7 (7-I) - BUCLE's second unowned fragment, and DG-RT-I amended.
# The gate approved a BUCHAR fragment modelled on pascalli_math_rt.c; the survey
# that implemented it found the same defect in BUBAS, whose ABS/ACS/ASN/ATN/COS/
# EXP/INT/LN/SIN/SQR/TAN lower to bare libm names in the user's module exactly as
# BUCHAR's seventeen builtins do. Every one of these eighteen is a leaf over
# binary64 with no language policy in it, so they are BUCLE's by LA1's own test
# and both languages name the same symbols. PASCALLI keeps its own five, which
# each carry a decision, and shares these implementations through the
# always_inline bucle_rt_* doors instead.
bucle_add_runtime_fragment(bucle_math_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_math_rt.c"
  SYMBOL    "kBucleMathRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCLE/RUNTIME-15-LIBM (DG-7-23-A, -B) - the program's own elementary functions,
# and the one C++ fragment. Every transcendental bucle_rt_* door used to forward
# to the C runtime, so a program computed whatever the machine's ucrtbase.dll
# computed; the doors now call this fragment, which is LLVM libc at
# llvmorg-22.1.8, vendored under third_party/llvm-libc. Three of its
# src/math/generic/ sources share file-scope names, hence UNITS.
#
# TARGET x86-64-v3 is not here for width, as linalg's is: LLVM libc picks its
# FMA or non-FMA algorithm at compile time, and the two differ in the last bit
# of atan and pow. The program baseline fixes which one a program runs, and
# bucle_libm below compiles the same sources at the same target so the
# compiler's constant folding takes the same path.
set(_BUCLE_LIBM_ROOT "${CMAKE_SOURCE_DIR}/third_party/llvm-libc")
set(_BUCLE_LIBM_CONFIG
    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/libm/bucle_libm_config.h")
set(_BUCLE_LIBM_ENTRY
    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_libm_rt.cpp")
set(_BUCLE_LIBM_UNITS
    "${_BUCLE_LIBM_ROOT}/src/math/generic/hypot.cpp"
    "${_BUCLE_LIBM_ROOT}/src/math/generic/log10.cpp"
    "${_BUCLE_LIBM_ROOT}/src/math/generic/log1p.cpp"
    "${_BUCLE_LIBM_ROOT}/src/math/generic/log2.cpp"
    "${_BUCLE_LIBM_ROOT}/src/math/generic/pow.cpp"
    "${_BUCLE_LIBM_ROOT}/src/math/generic/tan.cpp")
bucle_add_runtime_fragment(bucle_libm_rt
  SOURCE         "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_libm_rt.cpp"
  SYMBOL         "kBucleLibmRuntimeBitcode"
  NAMESPACE      "bucle::runtime::fragments"
  TARGET         "x86-64-v3"
  UNITS          ${_BUCLE_LIBM_UNITS}
  UNIT_NAMESPACE "LIBC_NAMESPACE"
  INCLUDES       "${_BUCLE_LIBM_ROOT}"
  FORCE_INCLUDE  "${_BUCLE_LIBM_CONFIG}")

# The same code, compiled into the compiler for constant folding
# (bucle::runtime::libm). Every flag that decides a value is the fragment's:
# the target, -ffp-contract=off, the configuration header and the per-unit
# namespaces. -nostdinc++ is here for a different reason than in the fragment:
# these translation units are x86-64-v3 inside a compiler built for generic
# x86-64, and an inline function they shared with the rest of the compiler
# would be one ODR definition the linker could take from the v3 copy. With no
# C++ library header visible, nothing they define is named outside them.
#
# The compiler therefore needs an AVX2+FMA host to fold a transcendental
# constant - the CPU the programs it builds already require by default.
add_library(bucle_libm STATIC
  "${_BUCLE_LIBM_ENTRY}"
  "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/libm/libm.cpp"
  ${_BUCLE_LIBM_UNITS})
target_include_directories(bucle_libm
  PUBLIC  ${BUCLE_INCLUDE_DIR}
  PRIVATE "${_RUNTIME_ABI_DIR}")
target_include_directories(bucle_libm SYSTEM PRIVATE "${_BUCLE_LIBM_ROOT}")
target_compile_options(bucle_libm PRIVATE
  -march=x86-64-v3 -ffp-contract=off -fno-math-errno -fwrapv
  -fno-exceptions -fno-rtti -nostdinc++
  -include "${_BUCLE_LIBM_CONFIG}")
set_source_files_properties("${_BUCLE_LIBM_ENTRY}"
  PROPERTIES COMPILE_DEFINITIONS "LIBC_NAMESPACE=bucle_libm_rt")
set_source_files_properties(
  "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/libm/libm.cpp"
  PROPERTIES COMPILE_DEFINITIONS "LIBC_NAMESPACE=bucle_libm_host")
foreach(_unit IN LISTS _BUCLE_LIBM_UNITS)
  get_filename_component(_stem "${_unit}" NAME_WE)
  # Vendored verbatim, so its warnings are upstream's to fix, not this build's.
  set_source_files_properties("${_unit}"
    PROPERTIES COMPILE_DEFINITIONS "LIBC_NAMESPACE=bucle_libm_rt_${_stem}"
               COMPILE_OPTIONS "-w")
endforeach()
add_dependencies(bucle_libm bucle_runtime_abi)
set_target_properties(bucle_libm PROPERTIES FOLDER "runtime")

# BUCLE/RUNTIME-7 (7-J) - the arithmetic contract's runtime half, and BUCLE's
# third unowned fragment. One symbol: the terminating report for an integer
# divisor that was zero at run time, which core lowering emits for all three
# languages and therefore may not name any of them (LA1). It is not three more
# lines in bucle_math_rt.c because a fragment cluster is linked whole, so that
# would put the whole libm surface into the -O 0 declaration set of a program
# whose only arithmetic is an integer division.
bucle_add_runtime_fragment(bucle_arith_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_arith_rt.c"
  SYMBOL    "kBucleArithRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCHAR/1-18A - the low-level file handle, and BUCLE's fourth unowned fragment.
#
# DG-1-18-I put it here rather than in languages/buchar/runtime/ on LA1's own
# test: opening a file, moving bytes and reporting a full device contain no
# language decision, so this is the same judgement RUNTIME-4 made about the
# string algorithms and RUNTIME-7I made about the elementary functions. PASCALLI
# and BUBAS acquire files by adding a surface, not a second runtime.
#
# No TARGET argument, deliberately: FRAGMENT_TARGETS in check_runtime_fragments.py
# raises only the numerical fragment to x86-64-v3 and fails a stray -march in
# either direction. I/O is syscall-bound and vectorizes nothing.
bucle_add_runtime_fragment(bucle_io_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_io_rt.c"
  SYMBOL    "kBucleIoRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCHAR/1-18B - the `.bud` portable binary container.
#
# Separate from bucle_io_rt on DG-RT-B's whole-cluster rule: a program that only
# writes raw bytes should carry no CRC table and no descriptor comparison,
# and carries no text scanner either - 1-18D put that in a third fragment. It is BUCLE's for DG-1-18-I's
# reason - framing and checksumming a record decide nothing about a language.
#
# No TARGET argument: the dense path is one bulk fread/fwrite and the checksum is
# a byte-serial table lookup, so a wider vector buys nothing.
bucle_add_runtime_fragment(bucle_bud_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_bud_rt.c"
  SYMBOL    "kBucleBudRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCHAR/1-18D - buffered numerical text.
#
# The third and last I/O fragment, and the cut W4 named before any of them
# existed: a program that only writes a .bud snapshot carries no strtod-class
# scanner, and a program that only writes a two-column log carries no CRC
# table. BUCLE's for DG-1-18-I's reason - splitting a line on a comma and
# turning a run of digits into a double decide nothing about a language.
#
# No TARGET argument: the scanner is a byte-serial walk over a buffer that ends
# in a CRT strtod call, and the formatter is a snprintf per cell. Neither
# vectorizes.
bucle_add_runtime_fragment(bucle_text_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_text_rt.c"
  SYMBOL    "kBucleTextRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCLE/RUNTIME-8 - the two terminating reports an allocation can end in, and
# BUCLE's fifth unowned fragment.
#
# DG-RT-L resolved to option (a): a failure the caller has no channel for is a
# diagnostic rather than an access violation. BUCLE's because the allocator is -
# core lowering emits bucle_rt_out_of_memory for Op::New, all three languages
# reach both symbols through bucle_rt_alloc.h, and no language adapter owns
# them (LA1).
#
# A fragment of its own on DG-RT-B's closure rule, and here the argument runs
# the other way from bucle_arith_rt's: practically every program links this one,
# so what matters is that it stay two symbols over two platform doors rather
# than acquire neighbours. Folding it into bucle_math_rt would put the whole
# libm declaration set into a program whose only allocation is one string.
#
# No TARGET argument: two print calls and an exit vectorize nothing.
bucle_add_runtime_fragment(bucle_oom_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_oom_rt.c"
  SYMBOL    "kBucleOomRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCLE/DYNLOAD-1 - target-platform library loading, and BUCLE's sixth unowned
# fragment.
#
# DG-7-2-C-D kept it out of BUCHAR/7-2D: a new core subsystem with a platform
# surface rather than a header addition. BUCLE's on LA1's own test - opening a
# file the operating system happens to execute contains no language decision -
# and runtime rather than compiler because its caller is, 7-2D's provider
# registry running inside the compiled program behind the direct solver's
# backend vtable.
#
# A fragment of its own on DG-RT-B's closure rule, argued as bucle_arith_rt's
# was: practically no program loads a library, so these five symbols must not
# ride into one on another cluster's back. Its closure is exactly those five -
# every platform call goes through an always_inline door in
# bucle_rt_platform.h's `dynamic libraries` block, so it references no other
# fragment.
#
# No TARGET argument: a path check, a character-set conversion and four platform
# calls vectorize nothing.
bucle_add_runtime_fragment(bucle_dynlib_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_dynlib_rt.c"
  SYMBOL    "kBucleDynlibRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCLE/RUNTIME-10 - the clocks, and BUCLE's seventh unowned fragment.
#
# BUCLE's on LA1's own test, the same one RUNTIME-4 applied to the string
# algorithms and 7-I to the elementary functions: reading a clock contains no
# language decision. What a language decides is the spelling of its surface and
# the type it hands back, and those live in its own tables.
#
# A fragment of its own on DG-RT-B's closure rule, argued as bucle_arith_rt's
# was: folding three clocks into bucle_math_rt would put the whole libm
# declaration set into a program whose only sin is that it timed a loop. Its
# closure is exactly these three - every platform call goes through an
# always_inline door in bucle_rt_platform.h's `clocks` block, so it references
# no other fragment.
#
# No TARGET argument: two platform calls, a division and one rdtsc vectorize
# nothing.
bucle_add_runtime_fragment(bucle_time_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_time_rt.c"
  SYMBOL    "kBucleTimeRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCLE/CMDLN-ARGS-1 - the program's command-line arguments, and BUCLE's eighth
# unowned fragment.
#
# BUCLE's on LA1's own test: splitting a command line contains no language
# decision. A fragment of its own on DG-RT-B's closure rule: a program that
# reads its arguments must not acquire a clock or a file handle to do it. Its
# closure is these two symbols plus the language's bucle_string_arc_from_bytes
# adapter; every platform call goes through the `process command line` block of
# bucle_rt_platform.h.
#
# No TARGET argument: a character scan and one conversion vectorize nothing.
bucle_add_runtime_fragment(bucle_args_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_args_rt.c"
  SYMBOL    "kBucleArgsRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCHAR/1-95 - SHA-256, and a BUCLE-owned fragment (DG-1-95-C: in-house rather
# than Windows CNG, so no link library reaches the link line).
#
# BUCLE's on LA1's own test: hashing bytes contains no language decision. A
# fragment of its own on DG-RT-B's closure rule: a program that hashes a string
# must not acquire a file handle to do it. Its closure is its two symbols plus
# the language's bucle_string_arc_from_bytes adapter; the file digest reaches
# its file through the platform doors in bucle_rt_platform.h.
#
# No TARGET argument: the compression function is a serial dependency chain
# that vectorizes nothing.
bucle_add_runtime_fragment(bucle_digest_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_digest_rt.c"
  SYMBOL    "kBucleDigestRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCLE/NETWORKING - loopback TCP sockets, and BUCLE's ninth unowned fragment.
#
# BUCLE's on LA4's own words - the target platform's own entry points belong in
# bucle_rt_platform.h "always" - and on LA1's test beside it: a byte stream is
# not a BUCHAR idea, and accepting a connection contains no language decision.
#
# A fragment of its own on DG-RT-B's closure rule, argued as bucle_dynlib_rt's
# was and with one more reason on top of it. Practically no program opens a
# socket, so folding these eleven symbols into bucle_io_rt would tie every
# program that opens a FILE to Winsock - and since DG-NET-C this fragment
# carries a LINK-LINE entry with it, so a program that acquired it on another
# cluster's back would acquire a ws2_32 import too. Its closure is exactly these
# eleven: every platform call goes through an always_inline door in
# bucle_rt_platform.h's `loopback sockets` block, so it references no other
# fragment.
#
# The ws2_32 requirement is declared in runtime_fragment.cpp beside the
# `provides` list rather than here, because it is a property of the PROGRAM that
# selects the fragment rather than of the bitcode this step produces. Nothing
# about building the bitcode needs Winsock: every platform entry point is a
# declaration, and a declaration links nothing.
#
# No TARGET argument: eleven argument checks and thirteen platform calls
# vectorize nothing.
bucle_add_runtime_fragment(bucle_net_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_net_rt.c"
  SYMBOL    "kBucleNetRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCLE/SYSTEM - child processes, and BUCLE's tenth unowned fragment.
#
# BUCLE's on LA4's own words - the target platform's own entry points belong in
# bucle_rt_platform.h "always" - and on LA1's test beside it: an exit code is
# not a BUCHAR idea, and waiting for a child contains no language decision.
#
# A fragment of its own on DG-RT-B's whole-cluster rule, argued as
# bucle_dynlib_rt's and bucle_net_rt's were: practically no program starts
# another program, so folding these seven symbols into bucle_io_rt would put the
# process machinery into every program that opens a file. Its closure is exactly
# these seven - every platform call goes through an always_inline door in
# bucle_rt_platform.h's `child processes` block, and the command-line composition
# is written out in the fragment - so it references no other fragment, not even
# the allocation reports: it has a status channel and reports a refused
# allocation through it rather than trapping.
#
# UNLIKE bucle_net_rt, IT CLAIMS NO HOST LIBRARY. Every platform entry point it
# reaches is a kernel32 export, which is already in the target sysroot's
# defaultLibs and already mapped into every Windows process, so this phase adds
# no `requiresLibraries` line in runtime_fragment.cpp, no jit.cpp generator and
# no staging entry beside libws2_32.a. DG-NET-C's mechanism is inherited and
# simply not needed.
#
# No TARGET argument: eleven platform calls and a byte-at-a-time quoter
# vectorize nothing.
bucle_add_runtime_fragment(bucle_proc_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_proc_rt.c"
  SYMBOL    "kBucleProcRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# PASCALLI/STR-PLUS - console input, and BUCLE's eleventh unowned fragment.
#
# BUCLE's on LA1's own test: taking the next character or the rest of a line
# from standard input contains no language decision. A fragment of its own on
# DG-RT-B's closure rule (DG-STR-PLUS-D): placed in bucle_string_rt, a program
# that reads only numbers acquired the string runtime, its adapters and ARC to
# discard a line end. Its closure is the two platform doors.
#
# No TARGET argument: two scanf calls vectorize nothing.
bucle_add_runtime_fragment(bucle_console_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_console_rt.c"
  SYMBOL    "kBucleConsoleRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCLE/ARC-UPGRADE-1 (DG-ARC-UPGRADE-1-B, option A) - the program allocator: a
# size-class allocator BUCLE owns, serving every small block a program
# allocates. No source names it; bindProgramAllocator renames the C allocator
# calls a module holds to it, after HEAPTRC and --fault-alloc have run. A
# fragment of its own on DG-RT-B's closure rule: it is linked into every program
# that allocates and must stay four symbols over the platform's allocator doors,
# and the output and exit doors of its foreign-block report (BUCLE/RUNTIME-16).
#
# No TARGET argument: a free list vectorizes nothing.
bucle_add_runtime_fragment(bucle_pool_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/src/compiler/backend/runtime/fragments/bucle_pool_rt.c"
  SYMBOL    "kBuclePoolRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# runtime_fragment.cpp registers all fifteen, so the fragment mechanism's own
# translation unit is the consumer here rather than a language provider adapter.
# They are BUCLE's, so they register with no language in the picture.
target_include_directories(bucle_runtime PRIVATE "${_BUCLE_FRAGMENT_DIR}")
add_dependencies(bucle_runtime bucle_fragment_bucle_string_rt
                               bucle_fragment_bucle_math_rt
                               bucle_fragment_bucle_libm_rt
                               bucle_fragment_bucle_arith_rt
                               bucle_fragment_bucle_io_rt
                               bucle_fragment_bucle_bud_rt
                               bucle_fragment_bucle_text_rt
                               bucle_fragment_bucle_oom_rt
                               bucle_fragment_bucle_dynlib_rt
                               bucle_fragment_bucle_time_rt
                               bucle_fragment_bucle_args_rt
                               bucle_fragment_bucle_net_rt
                               bucle_fragment_bucle_proc_rt
                               bucle_fragment_bucle_console_rt
                               bucle_fragment_bucle_pool_rt
                               bucle_fragment_bucle_digest_rt)

# BUCHAR/5-8b's linear-algebra kernels, the fragment this mechanism generalizes.
#
# BUCLE/RUNTIME-7 (7-H): the numerical fragment, and today the only one. Every
# other fragment is a collection, a string, a scalar door or a structural
# assembly pass; this one is where the dense element loops are, so it is the one
# TARGET applies to. x86-64-v3 is AVX2 + FMA, per DG-RT-G.
bucle_add_runtime_fragment(buchar_linalg_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/buchar/lowering/runtime/buchar_linalg_rt.c"
  SYMBOL    "kBucharLinalgBitcode"
  NAMESPACE "bucle::runtime::fragments"
  TARGET    "x86-64-v3")

# BUCHAR/7-2B2, 7-2C, 7-2C2: the direct solvers, one fragment per backend.
#
# 7-2B2 kept the persistent direct-factor resource boundary in a numerical
# fragment of its own, so a program using only iterative solvers does not
# acquire the dense reference backend. 7-2C added the native sparse LU behind an
# internal vtable and planned this split; LA4 admitted no header a
# language-private struct could live in, so it declined and kept one file.
# DG-LA4-A removed that obstacle and 7-2C2 performs the split, with the sparse
# Cholesky as its first consumer rather than its first casualty.
#
# The cut is the vtable's: the dispatcher owns the ABI symbols, the resources
# and the policy, and each backend is selected by the one accessor symbol it
# provides. Every one of them shares buchar_rt_shared.h and nothing else.
#
# TARGET is stated per fragment on the audit's own rule - a raised baseline must
# buy a wider vector or it is not raised. The dense backend's element loops
# vectorize and it is raised; the dispatcher is argument validation, the pattern
# pass is integer graph work, and the two sparse backends are gather/scatter
# over indices no vectorizer can widen, so all four take the portable default
# and lose nothing by it.
bucle_add_runtime_fragment(buchar_direct_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/buchar/lowering/runtime/buchar_direct_rt.c"
  SYMBOL    "kBucharDirectBitcode"
  NAMESPACE "bucle::runtime::fragments"
  PRIVATE_HEADERS "${CMAKE_SOURCE_DIR}/languages/buchar/runtime")

bucle_add_runtime_fragment(buchar_direct_structure_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/buchar/lowering/runtime/buchar_direct_structure_rt.c"
  SYMBOL    "kBucharDirectStructureBitcode"
  NAMESPACE "bucle::runtime::fragments"
  PRIVATE_HEADERS "${CMAKE_SOURCE_DIR}/languages/buchar/runtime")

bucle_add_runtime_fragment(buchar_direct_dense_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/buchar/lowering/runtime/buchar_direct_dense_rt.c"
  SYMBOL    "kBucharDirectDenseBitcode"
  NAMESPACE "bucle::runtime::fragments"
  TARGET    "x86-64-v3"
  PRIVATE_HEADERS "${CMAKE_SOURCE_DIR}/languages/buchar/runtime")

bucle_add_runtime_fragment(buchar_direct_lu_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/buchar/lowering/runtime/buchar_direct_lu_rt.c"
  SYMBOL    "kBucharDirectLuBitcode"
  NAMESPACE "bucle::runtime::fragments"
  PRIVATE_HEADERS "${CMAKE_SOURCE_DIR}/languages/buchar/runtime")

bucle_add_runtime_fragment(buchar_direct_chol_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/buchar/lowering/runtime/buchar_direct_chol_rt.c"
  SYMBOL    "kBucharDirectCholBitcode"
  NAMESPACE "bucle::runtime::fragments"
  PRIVATE_HEADERS "${CMAKE_SOURCE_DIR}/languages/buchar/runtime")

# BUCHAR/7-2D. The one fragment that reads the frozen external contract, so the
# one that takes PROVIDER_HEADERS. Portable default target: discovery is path
# composition and a file read, and negotiation is a handful of field compares.
bucle_add_runtime_fragment(buchar_direct_provider_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/buchar/lowering/runtime/buchar_direct_provider_rt.c"
  SYMBOL    "kBucharDirectProviderBitcode"
  NAMESPACE "bucle::runtime::fragments"
  PRIVATE_HEADERS  "${CMAKE_SOURCE_DIR}/languages/buchar/runtime"
  PROVIDER_HEADERS "${CMAKE_SOURCE_DIR}/languages/buchar/providers")

# BUCLE/RUNTIME-5 - the BUCHAR scalar, string and ARC runtime, three fragments
# for three ABI clusters (DG-RT-B). buchar_string_rt.c is every symbol that
# reads or writes a BucharString payload, so the layout has one C spelling;
# buchar_complex_rt.c is the div/pow_int closure, which a program without
# complex arithmetic never links; buchar_rt.c is the rest of the scalar
# surface, which knows no payload at all. The sources live in
# languages/buchar/runtime/ beside buchar_abi.json, not in the manifest -
# handwrittenBuildFiles is the provider adapter's C++ list and a .c compiled to
# bitcode cannot go there, which is the precedent buchar_linalg_rt.c set.
bucle_add_runtime_fragment(buchar_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/buchar/runtime/buchar_rt.c"
  SYMBOL    "kBucharRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

bucle_add_runtime_fragment(buchar_complex_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/buchar/runtime/buchar_complex_rt.c"
  SYMBOL    "kBucharComplexRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

bucle_add_runtime_fragment(buchar_string_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/buchar/runtime/buchar_string_rt.c"
  SYMBOL    "kBucharStringRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

bucle_add_runtime_fragment(buchar_variant_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/buchar/runtime/buchar_variant_rt.c"
  SYMBOL    "kBucharVariantRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCHAR/5-38 - the arbitrary-precision integer. A fragment of its own because
# it is one closure no other BUCHAR runtime reaches, so a program that computes
# no bigint links none of it. It calls the string fragment for str() and the
# shared string adapters for bigint(s), and so is registered ahead of it.
bucle_add_runtime_fragment(buchar_bigint_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/buchar/runtime/buchar_bigint_rt.c"
  SYMBOL    "kBucharBigIntRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCLE/RUNTIME-6 - the collections, two fragments for two ABI clusters.
# buchar_collections_rt.c holds dynarray, list and set together because the
# element-witness markers make the three a cycle in the call graph rather than
# three separable domains; buchar_sparse_rt.c holds the COO/CSR pair, which
# carries no element descriptor and reaches none of that cycle, so a program
# that only assembles a sparse matrix links no hash table.
bucle_add_runtime_fragment(buchar_collections_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/buchar/runtime/buchar_collections_rt.c"
  SYMBOL    "kBucharCollectionsRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

bucle_add_runtime_fragment(buchar_sparse_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/buchar/runtime/buchar_sparse_rt.c"
  SYMBOL    "kBucharSparseRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCHAR/1-39 - the loopback socket surface's ARC boxes.
#
# A fragment of its own on DG-RT-B's whole-cluster rule, and the argument is
# BUCLE/NETWORKING's own one level out: practically no program opens a socket,
# and this cluster is the only thing in the BUCHAR runtime that reaches
# bucle_net_rt - which since DG-NET-C carries a -lws2_32 link-line entry with
# it. Folded into buchar_rt, every BUCHAR program that printed a number would
# acquire a Winsock import it never uses.
#
# No TARGET: it boxes a descriptor and latches a category, and there is not a
# loop in it to widen.
bucle_add_runtime_fragment(buchar_net_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/buchar/runtime/buchar_net_rt.c"
  SYMBOL    "kBucharNetRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCLE/RUNTIME-2 declared the first of these to prove the mechanism on a
# language runtime; BUCLE/RUNTIME-3B completed the conversion and split BUBAS
# along its one ABI boundary (DG-RT-B). bubas_string_rt.c is every symbol that
# knows the BubasString layout, so the layout has one C spelling; bubas_rt.c is
# the scalar surface, and a BUBAS program with no strings links it alone.
bucle_add_runtime_fragment(bubas_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/bubas/runtime/bubas_rt.c"
  SYMBOL    "kBubasRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

bucle_add_runtime_fragment(bubas_string_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/bubas/runtime/bubas_string_rt.c"
  SYMBOL    "kBubasStringRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# BUCLE/RUNTIME-3A - the PASCALLI pilot, three fragments for three ABI clusters
# (DG-RT-B). The string closure is indivisible: alloc reaches strings_init,
# which publishes the descriptor that names arc_destructor. The scalar builtins
# and the set bitset share nothing with it or with each other, so a program that
# uses sets and no strings links one small fragment.
bucle_add_runtime_fragment(pascalli_string_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/pascalli/runtime/pascalli_string_rt.c"
  SYMBOL    "kPascalliStringRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

bucle_add_runtime_fragment(pascalli_math_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/pascalli/runtime/pascalli_math_rt.c"
  SYMBOL    "kPascalliMathRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

bucle_add_runtime_fragment(pascalli_set_rt
  SOURCE    "${CMAKE_SOURCE_DIR}/languages/pascalli/runtime/pascalli_set_rt.c"
  SYMBOL    "kPascalliSetRuntimeBitcode"
  NAMESPACE "bucle::runtime::fragments")

# ---- passes (AST/BIR) ----
add_library(bucle_passes STATIC
  ${BUCLE_SRC_DIR}/compiler/sem/passes/pass_manager.cpp
  ${BUCLE_SRC_DIR}/compiler/sem/passes/pass_plan.cpp
  ${BUCLE_SRC_DIR}/compiler/sem/passes/registry.cpp
  ${BUCLE_SRC_DIR}/compiler/sem/passes/basic_ast_passes.cpp
  # headers are in include/, no need to list
)
target_include_directories(bucle_passes PUBLIC ${BUCLE_INCLUDE_DIR})
target_link_libraries(bucle_passes PUBLIC bucle::ast_core bucle_sem)

# ---- BIR core ----
add_library(bucle_bir STATIC
  ${BUCLE_SRC_DIR}/compiler/bir/types.cpp
  ${BUCLE_SRC_DIR}/compiler/bir/builder.cpp
  ${BUCLE_SRC_DIR}/compiler/bir/verifier.cpp
  ${BUCLE_SRC_DIR}/compiler/bir/printer.cpp
)
target_include_directories(bucle_bir PUBLIC ${BUCLE_INCLUDE_DIR})

# ---- lowering ----
add_library(bucle_lowering STATIC
  ${BUCLE_SRC_DIR}/compiler/lowering/ast_to_bir.cpp
  ${BUCLE_SRC_DIR}/compiler/lowering/bir_to_llvm.cpp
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

# ---- LLVM middle-end pass pipeline ----
# Shared by ahead-of-time emission (bucle_llvmutil) and in-memory execution
# (bucle_jit) so both run the same optimisation pipeline. Kept in its own
# target so the JIT does not have to link the LLD driver that pipeline.cpp uses.
add_library(bucle_llvmopt STATIC
  ${BUCLE_SRC_DIR}/compiler/backend/llvm/opt_pipeline.cpp
  ${BUCLE_SRC_DIR}/compiler/backend/llvm/libm_fold.cpp
)
target_include_directories(bucle_llvmopt PUBLIC ${BUCLE_INCLUDE_DIR} ${LLVM_INCLUDE_DIRS})
# BUCLE/LIBM-FOLD: libm_fold.cpp folds with bucle::runtime::libm.
target_link_libraries(bucle_llvmopt PUBLIC ${llvm_libs_bucle} bucle_libm)

# ---- LLVM pipeline / emit ----
add_library(bucle_llvmutil STATIC
  ${BUCLE_SRC_DIR}/compiler/backend/llvm/pipeline.cpp
)
target_include_directories(bucle_llvmutil PUBLIC ${BUCLE_INCLUDE_DIR} ${LLVM_INCLUDE_DIRS})
# Needed by <lld/Common/Driver.h> usage in pipeline.cpp
target_compile_definitions(bucle_llvmutil PRIVATE LLD_HAS_DRIVERS)
target_link_libraries(bucle_llvmutil PUBLIC
  ${llvm_libs_bucle}
  bucle_llvmopt
  bucle_utils
  lldCommon
  lldMinGW
)

# ---- Target sysroot for BUCHAR-generated programs (BUCLE/TOOLCHAIN, T3) ----
# `--emit exe` links every generated program against the private LLVM-MinGW
# UCRT sysroot (concept 4), never against whatever toolchain built the
# compiler itself (DG-TC-A: MinGW-UCRT is the only program target). This
# packages that sysroot beside the CLI executables so pipeline.cpp's
# linkObjects() can locate it relative to its own running exe.
#
# BUCLE_TARGET_SYSROOT_SOURCE must point at an LLVM-MinGW UCRT installation
# root (the directory containing x86_64-w64-mingw32/ and lib/clang/). Every
# release preset should set it, including the clang-cl ones: this is target
# selection for the *programs* buchar.exe emits, unrelated to which toolchain
# built buchar.exe itself.
if(DEFINED BUCLE_TARGET_SYSROOT_SOURCE AND NOT BUCLE_TARGET_SYSROOT_SOURCE STREQUAL "")
  set(_MG_ROOT "${BUCLE_TARGET_SYSROOT_SOURCE}")
  set(_MG_LIB  "${_MG_ROOT}/x86_64-w64-mingw32/lib")

  set(_MG_BUILTINS "")
  file(GLOB _MG_CLANG_VER_DIRS "${_MG_ROOT}/lib/clang/*")
  foreach(_d IN LISTS _MG_CLANG_VER_DIRS)
    if(EXISTS "${_d}/lib/windows/libclang_rt.builtins-x86_64.a")
      set(_MG_BUILTINS "${_d}/lib/windows/libclang_rt.builtins-x86_64.a")
    endif()
  endforeach()

  # OTHER/LICENCE-5, DG-LICENCE-G: the two notice texts are members of this
  # set, not an optional extra. Everything below is linked into the user's
  # program, and the mingw-w64 half carries a binary-redistribution condition
  # that the program's author can only discharge if the file that states it
  # actually shipped. A sysroot without its notices is therefore as unusable
  # as one without crt2.o, and gets the same treatment.
  #
  # `COPYING.MinGW-w64-runtime.txt` is the file mingw-w64 wrote for this case;
  # its own text says a binary package may simply copy it to satisfy the
  # runtime's licence requirements. Its siblings under the same directory -
  # COPYING.MinGW-w64.txt, winpthreads, winstorecompat - cover code that is
  # not in this list, so staging them would overstate what is shipped.
  set(_MG_NOTICE_LLVM   "${_MG_ROOT}/LICENSE.TXT")
  set(_MG_NOTICE_MINGW  "${_MG_ROOT}/x86_64-w64-mingw32/share/mingw32/COPYING.MinGW-w64-runtime.txt")

  set(_MG_SYSROOT_FILES
    "${_MG_LIB}/crt2.o" "${_MG_LIB}/crtbegin.o" "${_MG_LIB}/crtend.o"
    "${_MG_LIB}/libmingw32.a" "${_MG_LIB}/libmingwex.a" "${_MG_LIB}/libmoldname.a"
    "${_MG_LIB}/libunwind.a" "${_MG_LIB}/libmsvcrt.a" "${_MG_LIB}/libkernel32.a"
    "${_MG_LIB}/libadvapi32.a" "${_MG_LIB}/libshell32.a" "${_MG_LIB}/libuser32.a"
    "${_MG_LIB}/libws2_32.a"
    "${_MG_NOTICE_LLVM}" "${_MG_NOTICE_MINGW}"
  )
  set(_MG_MISSING FALSE)
  foreach(_f IN LISTS _MG_SYSROOT_FILES)
    if(NOT EXISTS "${_f}")
      set(_MG_MISSING TRUE)
    endif()
  endforeach()
  if(NOT _MG_BUILTINS)
    set(_MG_MISSING TRUE)
  endif()

  if(_MG_MISSING)
    message(WARNING "BUCLE_TARGET_SYSROOT_SOURCE='${_MG_ROOT}' is missing one or "
                     "more required sysroot files; '--emit exe' will fail at run "
                     "time with a diagnostic until this is corrected.")
  else()
    # Stage at configure time (static toolchain files, no build dependency),
    # then copy into the per-config runtime output directory at build time so
    # $<CONFIG> resolves correctly.
    set(_MG_STAGE "${CMAKE_BINARY_DIR}/gen/target_sysroot")
    file(MAKE_DIRECTORY "${_MG_STAGE}/crt" "${_MG_STAGE}/lib" "${_MG_STAGE}/builtins")
    file(COPY "${_MG_LIB}/crt2.o" "${_MG_LIB}/crtbegin.o" "${_MG_LIB}/crtend.o"
         DESTINATION "${_MG_STAGE}/crt")
    file(COPY
         "${_MG_LIB}/libmingw32.a" "${_MG_LIB}/libmingwex.a" "${_MG_LIB}/libmoldname.a"
         "${_MG_LIB}/libunwind.a" "${_MG_LIB}/libmsvcrt.a" "${_MG_LIB}/libkernel32.a"
         "${_MG_LIB}/libadvapi32.a" "${_MG_LIB}/libshell32.a" "${_MG_LIB}/libuser32.a"
         # BUCLE/NETWORKING, DG-NET-C. Staged but deliberately NOT added to
         # defaultLibs below: the archive has to be present for a link to be
         # possible at all, and which programs name it is decided per program by
         # the fragment that requires it. Putting it in defaultLibs instead would
         # have been one line and would have made "which host libraries does this
         # program require" unanswerable from the program, which is what DG-RT-B's
         # smallest-set rule is for. An unreferenced import library contributes no
         # import directory entry either way, so this is an audit property rather
         # than a runtime cost - and the audit property is the one that matters,
         # because the next fragment with a library requirement inherits whichever
         # answer is given here.
         "${_MG_LIB}/libws2_32.a"
         DESTINATION "${_MG_STAGE}/lib")
    file(COPY "${_MG_BUILTINS}" DESTINATION "${_MG_STAGE}/builtins")
    # Unconditional: _MG_SYSROOT_FILES already refused a toolchain missing
    # either of these, so an `if(EXISTS)` here could only hide a bug.
    file(COPY "${_MG_NOTICE_LLVM}" "${_MG_NOTICE_MINGW}" DESTINATION "${_MG_STAGE}")

    # Manifest (concept 4.3). The library group is repeated because that is
    # what the reference `clang --target=x86_64-w64-windows-gnu -### ...`
    # driver invocation emits: GNU-flavour archive resolution is single-pass,
    # and the two groups close the circular mingwex/msvcrt dependency. Proven
    # byte-identical against the MSVC-linked build for t846, t308 and t253
    # (see docs/references/phases/bucle-toolchain.md).
    file(WRITE "${_MG_STAGE}/toolchain.json" [=[{
  "targetTriple": "x86_64-w64-windows-gnu",
  "objectFormat": "coff",
  "machine": "i386pep",
  "cpuBaseline": "x86-64-v3",
  "subsystem": "console",
  "entryPoint": "mainCRTStartup",
  "minWindowsVersion": "10.0",
  "runtimeAbi": "ucrt",
  "startupObjects": ["crt/crt2.o", "crt/crtbegin.o"],
  "crtEndObject": "crt/crtend.o",
  "libraryDirs": ["lib", "builtins"],
  "defaultLibs": [
    "mingw32", "builtins/libclang_rt.builtins-x86_64.a", "unwind", "moldname", "mingwex", "msvcrt",
    "advapi32", "shell32", "user32", "kernel32",
    "mingw32", "builtins/libclang_rt.builtins-x86_64.a", "unwind", "moldname", "mingwex", "msvcrt",
    "kernel32"
  ]
}
]=])

    add_custom_target(bucle_target_sysroot ALL
      COMMAND ${CMAKE_COMMAND} -E make_directory
              "${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/lib/targets/x86_64-windows-ucrt"
      COMMAND ${CMAKE_COMMAND} -E copy_directory
              "${_MG_STAGE}"
              "${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/lib/targets/x86_64-windows-ucrt"
      COMMENT "Packaging the LLVM-MinGW UCRT target sysroot beside the compiler executables"
      VERBATIM
    )
  endif()
else()
  message(STATUS "BUCLE_TARGET_SYSROOT_SOURCE not set: '--emit exe' will fail at "
                  "run time (no target sysroot packaged). Set it to an LLVM-MinGW "
                  "UCRT installation root to enable EXE emission.")
endif()

# ---- Licence and notice set beside the executables (OTHER/LICENCE-5) ----
# DG-LICENCE-G: the notices are authored files in the tree, staged verbatim,
# and verified against the staged artefacts by
# tests/runtime/check_license_notices.py. They are not assembled here, because
# a generator would only move the place where a hand-written component list
# can disagree with reality - it would not remove it.
#
# The destination is `licenses/` beside the executables, which is the layout
# BUCHAR/INSTALL-1's S2 install image already names. The two third-party MIT
# texts are renamed on the way in so one flat directory can hold both.
#
# The LLVM and mingw-w64 texts are NOT copied here: they sit with the target
# sysroot above, because they cover its contents as well as the compiler's and
# the sysroot travels with the compiler either way. NOTICE names both places.
set(_BUCLE_LICENCE_STAGE "${CMAKE_BINARY_DIR}/gen/licenses")
set(_BGLAB_LICENCE_STAGE "${CMAKE_BINARY_DIR}/gen/bglab_licenses")
set(_BUCLE_LICENCE_FILES
  "NOTICE"                              "NOTICE"
  "NOTICE-COMPILED-PROGRAM.txt"         "NOTICE-COMPILED-PROGRAM.txt"
  "LICENSE"                             "LICENSE"
  "COPYRIGHT"                           "COPYRIGHT"
  "TRADEMARKS.md"                       "TRADEMARKS.md"
  "LICENSES/Apache-2.0.txt"             "Apache-2.0.txt"
  "LICENSES/LLVM-exception.txt"         "LLVM-exception.txt"
  "LICENSES/MIT.txt"                    "MIT.txt"
  "LICENSES/LicenseRef-BUCHAR-marks.txt" "LicenseRef-BUCHAR-marks.txt"
  "LICENSES/CC-BY-4.0.txt"              "CC-BY-4.0.txt"
  "third_party/nlohmann/licence.mit"    "nlohmann-json.licence.mit"
  "third_party/cxxopts/licence.mit"     "cxxopts.licence.mit"
)
list(LENGTH _BUCLE_LICENCE_FILES _BUCLE_LICENCE_COUNT)
math(EXPR _BUCLE_LICENCE_LAST "${_BUCLE_LICENCE_COUNT} / 2 - 1")
foreach(_i RANGE ${_BUCLE_LICENCE_LAST})
  math(EXPR _srcIdx "${_i} * 2")
  math(EXPR _dstIdx "${_i} * 2 + 1")
  list(GET _BUCLE_LICENCE_FILES ${_srcIdx} _src)
  list(GET _BUCLE_LICENCE_FILES ${_dstIdx} _dst)
  if(NOT EXISTS "${BUCLE_ROOT}/${_src}")
    message(FATAL_ERROR
      "Licence staging: '${_src}' is missing from the repository. Every file "
      "NOTICE promises a distribution carries is authored and tracked here, so "
      "an absent one is a defect in this tree rather than in a toolchain.")
  endif()
  # COPYONLY, so re-running CMake after editing a notice restages it.
  configure_file("${BUCLE_ROOT}/${_src}" "${_BUCLE_LICENCE_STAGE}/${_dst}" COPYONLY)
  # The bglab image carries the same set, less the compiled-program notice:
  # bglab builds no program (DG-BUCLE-LAB-1-D).
  if(NOT _dst STREQUAL "NOTICE-COMPILED-PROGRAM.txt")
    configure_file("${BUCLE_ROOT}/${_src}" "${_BGLAB_LICENCE_STAGE}/${_dst}" COPYONLY)
  endif()
endforeach()

# ---- The bglab image's notices (CLI/BUCLE-LAB-5, DG-BUCLE-LAB-5-A) ----
# The bglab image has no target sysroot, so the LLVM Project and mingw-w64
# runtime texts, which sit with the sysroot in the BUCHAR image, join its one
# licenses/ directory under the names NOTICE gives them there. bglab.exe links
# libc++, libunwind, the compiler-rt builtins and the mingw-w64 runtime, so
# both apply to it. The bglab_licenses component in
# tests/packaging/install_set.py installs this directory as it stands, and
# tests/runtime/check_license_notices.py --product bglab checks it against
# what `bglab licence` names. Absent with no sysroot source, which that check
# reports, as it does for the BUCHAR image.
if(DEFINED _MG_NOTICE_LLVM AND EXISTS "${_MG_NOTICE_LLVM}")
  configure_file("${_MG_NOTICE_LLVM}"
                 "${_BGLAB_LICENCE_STAGE}/LLVM-LICENSE.TXT" COPYONLY)
endif()
if(DEFINED _MG_NOTICE_MINGW AND EXISTS "${_MG_NOTICE_MINGW}")
  configure_file("${_MG_NOTICE_MINGW}"
                 "${_BGLAB_LICENCE_STAGE}/COPYING.MinGW-w64-runtime.txt" COPYONLY)
endif()

add_custom_target(bucle_licence_set ALL
  COMMAND ${CMAKE_COMMAND} -E make_directory
          "${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/licenses"
  COMMAND ${CMAKE_COMMAND} -E copy_directory
          "${_BUCLE_LICENCE_STAGE}"
          "${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/licenses"
  COMMENT "Packaging the licence and notice set beside the compiler executables"
  VERBATIM
)

# ---- LLVM ORC in-memory execution ----
add_library(bucle_jit STATIC
  ${BUCLE_SRC_DIR}/compiler/backend/llvm/jit.cpp
)
target_include_directories(bucle_jit PUBLIC ${BUCLE_INCLUDE_DIR} ${LLVM_INCLUDE_DIRS})
target_link_libraries(bucle_jit PUBLIC ${llvm_libs_bucle_jit} bucle_llvmopt)
target_link_libraries(bucle_cli_cmd_engines PUBLIC bucle_jit)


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

  set(_LOWER_ROOT "${_STABLE_ROOT}")
  if(_LOWER_MODE STREQUAL "Dev")
    set(_LOWER_ROOT "${_DEV_ROOT}")
  elseif(NOT _LOWER_MODE STREQUAL "Stable")
    message(FATAL_ERROR "Language '${L}': invalid LOWER source mode '${_LOWER_MODE}'. Use Dev|Stable.")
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
  set(BUCLE_LANG_${LU}_LOWER_ROOT  "${_LOWER_ROOT}"    PARENT_SCOPE)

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

# ---- BUCHAR provider adapter — generated cmake fragment ----
include("${BUCLE_LANG_DIR}/buchar/cmake/buchar_init.cmake" OPTIONAL)

# BUCLE/RUNTIME-2: each language's runtime registration file includes the
# embedded bitcode header of the fragment it registers.
# Wired here rather than in <lang>_init.cmake, which is generated from
# manifest.json and would lose a hand edit on the next regeneration; the
# manifest describes source ownership and has no slot for a build-time
# include directory or a custom-target dependency.
if(TARGET bucle_lang_buchar_provider_adapter)
  target_include_directories(bucle_lang_buchar_provider_adapter PRIVATE
    "${_BUCLE_FRAGMENT_DIR}")
  add_dependencies(bucle_lang_buchar_provider_adapter
    bucle_fragment_buchar_linalg_rt
    bucle_fragment_buchar_direct_rt
    bucle_fragment_buchar_direct_structure_rt
    bucle_fragment_buchar_direct_dense_rt
    bucle_fragment_buchar_direct_lu_rt
    bucle_fragment_buchar_direct_chol_rt
    bucle_fragment_buchar_direct_provider_rt
    bucle_fragment_buchar_rt
    bucle_fragment_buchar_complex_rt
    bucle_fragment_buchar_string_rt
    bucle_fragment_buchar_variant_rt
    bucle_fragment_buchar_bigint_rt
    bucle_fragment_buchar_collections_rt
    bucle_fragment_buchar_sparse_rt
    bucle_fragment_buchar_net_rt)
endif()

# ---- BUCHAR formatter (OBJECT library so static init always links) ----
set(_BUCHAR_FMT_DIR "${BUCLE_LANG_DIR}/buchar/fmt")
if(EXISTS "${_BUCHAR_FMT_DIR}/src/buchar_formatter.cpp")
  add_library(buchar_fmt OBJECT
    ${_BUCHAR_FMT_DIR}/src/buchar_formatter.cpp
    ${_BUCHAR_FMT_DIR}/src/buchar_fmt_defaults.cpp
    ${_BUCHAR_FMT_DIR}/src/buchar_fmt_init.cpp
  )
  target_include_directories(buchar_fmt PUBLIC
    ${_BUCHAR_FMT_DIR}/include
    ${BUCLE_LANG_DIR}/buchar/ast/include
    ${BUCLE_LANG_BUCHAR_AST_ROOT}/ast/include
    ${BUCLE_INCLUDE_DIR}
    ${PROJECT_SOURCE_DIR}/third_party
  )
  target_link_libraries(buchar_fmt PUBLIC bucle::fmt bucle::ast_core)
  set_target_properties(buchar_fmt PROPERTIES FOLDER "languages/buchar")
endif()

# ---- Pascalli provider adapter — generated cmake fragment ----
include("${BUCLE_LANG_DIR}/pascalli/cmake/pascalli_init.cmake" OPTIONAL)

# BUCLE/RUNTIME-3A: pascalli_runtime.cpp includes the three PASCALLI fragments'
# embedded bitcode headers. Wired here for the reason stated at the BUCHAR site
# above - pascalli_init.cmake is generated from manifest.json, so a hand edit
# there would be lost to the next regeneration.
if(TARGET bucle_lang_pascalli_provider_adapter)
  target_include_directories(bucle_lang_pascalli_provider_adapter PRIVATE
    "${_BUCLE_FRAGMENT_DIR}")
  add_dependencies(bucle_lang_pascalli_provider_adapter
    bucle_fragment_pascalli_string_rt
    bucle_fragment_pascalli_math_rt
    bucle_fragment_pascalli_set_rt)
endif()

# ---- Pascalli formatter (OBJECT library so static init always links) ----
set(_PASCALLI_FMT_DIR "${BUCLE_LANG_DIR}/pascalli/fmt")
if(EXISTS "${_PASCALLI_FMT_DIR}/src/pascalli_formatter.cpp")
  add_library(pascalli_fmt OBJECT
    ${_PASCALLI_FMT_DIR}/src/pascalli_formatter.cpp
    ${_PASCALLI_FMT_DIR}/src/pascalli_fmt_defaults.cpp
    ${_PASCALLI_FMT_DIR}/src/pascalli_fmt_init.cpp
  )
  target_include_directories(pascalli_fmt PUBLIC
    ${_PASCALLI_FMT_DIR}/include
    ${BUCLE_LANG_DIR}/pascalli/ast/include
    ${BUCLE_LANG_PASCALLI_AST_ROOT}/ast/include
    ${BUCLE_INCLUDE_DIR}
    ${PROJECT_SOURCE_DIR}/third_party
  )
  target_link_libraries(pascalli_fmt PUBLIC bucle::fmt bucle::ast_core)
  set_target_properties(pascalli_fmt PROPERTIES FOLDER "languages/pascalli")
endif()

# ---- BUBAS provider adapter — generated cmake fragment ----
include("${BUCLE_LANG_DIR}/bubas/cmake/bubas_init.cmake" OPTIONAL)

# BUCLE/RUNTIME-3B: bubas_runtime.cpp includes both BUBAS fragments' embedded
# bitcode headers. Wired here for the reason stated at the BUCHAR site above.
if(TARGET bucle_lang_bubas_provider_adapter)
  target_include_directories(bucle_lang_bubas_provider_adapter PRIVATE
    "${_BUCLE_FRAGMENT_DIR}")
  add_dependencies(bucle_lang_bubas_provider_adapter
    bucle_fragment_bubas_rt
    bucle_fragment_bubas_string_rt)
endif()

# ---- BUBAS formatter (OBJECT library so static init always links) ----
set(_BUBAS_FMT_DIR "${BUCLE_LANG_DIR}/bubas/fmt")
if(EXISTS "${_BUBAS_FMT_DIR}/src/bubas_formatter.cpp")
  add_library(bubas_fmt OBJECT
    ${_BUBAS_FMT_DIR}/src/bubas_formatter.cpp
    ${_BUBAS_FMT_DIR}/src/bubas_fmt_defaults.cpp
    ${_BUBAS_FMT_DIR}/src/bubas_fmt_init.cpp
  )
  target_include_directories(bubas_fmt PUBLIC
    ${_BUBAS_FMT_DIR}/include
    ${BUCLE_LANG_DIR}/bubas/ast/include
    ${BUCLE_LANG_BUBAS_AST_ROOT}/ast/include
    ${BUCLE_INCLUDE_DIR}
    ${PROJECT_SOURCE_DIR}/third_party
  )
  target_link_libraries(bubas_fmt PUBLIC bucle::fmt bucle::ast_core)
  set_target_properties(bubas_fmt PROPERTIES FOLDER "languages/bubas")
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
  bucle_add_win_manifest(${L})
  bucle_add_compiler_stack(${L})
  # BUCHAR/INSTALL-7: a language that ships Windows resources - its program
  # icon and the icons of its file types - states them in its own tree, so
  # this loop names no language.
  if(EXISTS "${_STABLE_ROOT}/tools/${L}/${L}.rc")
    bucle_add_win_resource(${L} "${_STABLE_ROOT}/tools/${L}/${L}.rc")
  endif()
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
bucle_add_cut_cli("bubas")

# Include language formatter object files in cut CLIs (forces static-init registration to run)
if(TARGET buchar AND TARGET buchar_fmt)
  target_sources(buchar PRIVATE $<TARGET_OBJECTS:buchar_fmt>)
endif()
if(TARGET pascalli AND TARGET pascalli_fmt)
  target_sources(pascalli PRIVATE $<TARGET_OBJECTS:pascalli_fmt>)
endif()
if(TARGET bubas AND TARGET bubas_fmt)
  target_sources(bubas PRIVATE $<TARGET_OBJECTS:bubas_fmt>)
endif()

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
        ${BUCLE_SRC_DIR}/tools/bucle/commands/bootstrap_command.cpp
        ${BUCLE_SRC_DIR}/tools/bucle/commands/bootstrap_command.hpp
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

  # run command (always available; uses shared in-memory compile/JIT engines)
  add_library(cmd_run OBJECT
    ${BUCLE_SRC_DIR}/tools/bucle/commands/run_command.cpp
    ${BUCLE_SRC_DIR}/tools/bucle/commands/run_command.hpp
  )
  target_include_directories(cmd_run PRIVATE ${BUCLE_INCLUDE_DIR} ${LLVM_INCLUDE_DIRS})
  target_link_libraries(cmd_run PRIVATE
    cxxopts
    bucle_cli_cmd_engines
    bucle_jit
  )

  # fmt command (always available; uses bucle_fmt + bucle_cli_cmd_engines)
  add_library(cmd_fmt OBJECT
    ${BUCLE_SRC_DIR}/tools/bucle/commands/fmt_command.cpp
    ${BUCLE_SRC_DIR}/tools/bucle/commands/fmt_command.hpp
  )
  target_include_directories(cmd_fmt PRIVATE ${BUCLE_INCLUDE_DIR})
  target_link_libraries(cmd_fmt PRIVATE
    cxxopts
    bucle::fmt
    bucle_cli_cmd_engines
  )


  add_executable(bucle
    ${BUCLE_SRC_DIR}/tools/bucle/cli/main.cpp
    ${BUCLE_SRC_DIR}/tools/bucle/cli/registry.cpp
    $<$<BOOL:${_ENABLE_LEX}>:$<TARGET_OBJECTS:cmd_lex>>
    $<$<BOOL:${BUCLE_CLI_GEN}>:$<TARGET_OBJECTS:cmd_gen>>
    $<$<BOOL:${_ENABLE_PARSE}>:$<TARGET_OBJECTS:cmd_parse>>
    $<$<BOOL:${_ENABLE_SUBMIT}>:$<TARGET_OBJECTS:cmd_submit>>
    $<TARGET_OBJECTS:cmd_compile>
    $<TARGET_OBJECTS:cmd_run>
    $<TARGET_OBJECTS:cmd_fmt>
  )
  bucle_add_win_manifest(bucle)
  bucle_add_compiler_stack(bucle)
  bucle_add_win_resource(bucle "${BUCLE_SRC_DIR}/platform/windows/bucle.rc")
  target_include_directories(bucle PRIVATE ${BUCLE_INCLUDE_DIR})
  # Ensure the provider registrar object is linked into bucle
  if(TARGET bucle_lang_buchar_provider_adapter)
    target_sources(bucle PRIVATE $<TARGET_OBJECTS:bucle_lang_buchar_provider_adapter>)
  endif()
  # Register Pascalli provider in the swiss-army CLI as well
  if(TARGET bucle_lang_pascalli_provider_adapter)
    target_sources(bucle PRIVATE $<TARGET_OBJECTS:bucle_lang_pascalli_provider_adapter>)
  endif()
  # Register BUBAS provider in the swiss-army CLI
  if(TARGET bucle_lang_bubas_provider_adapter)
    target_sources(bucle PRIVATE $<TARGET_OBJECTS:bucle_lang_bubas_provider_adapter>)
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
  # Include language formatter object files in bucle (forces static-init to run)
  if(TARGET buchar_fmt)
    target_sources(bucle PRIVATE $<TARGET_OBJECTS:buchar_fmt>)
  endif()
  if(TARGET pascalli_fmt)
    target_sources(bucle PRIVATE $<TARGET_OBJECTS:pascalli_fmt>)
  endif()
  if(TARGET bubas_fmt)
    target_sources(bucle PRIVATE $<TARGET_OBJECTS:bubas_fmt>)
  endif()
endif()

# =============================
# bglab - the BUCLE grammar lab (CLI/BUCLE-LAB-1)
# =============================
# The dynamic half of `bucle parse` alone: a .bg grammar and a source give
# a syntax check or, when the grammar builds nodes, a tree. It is neither the
# fused CLI nor a language cut CLI: it links no language provider, no semantic
# layer, no lowering and no LLVM, and its size is part of what it is for
# (DG-BUCLE-LAB-C).
if(BUCLE_BUILD_TOOLS)
  add_executable(bglab
    ${BUCLE_SRC_DIR}/tools/bglab/cli/main.cpp
    ${BUCLE_SRC_DIR}/tools/bglab/commands/check_command.cpp
    ${BUCLE_SRC_DIR}/tools/bglab/commands/licence_command.cpp
    ${BUCLE_SRC_DIR}/tools/bglab/commands/parse_command.cpp
    ${BUCLE_SRC_DIR}/tools/bglab/lab/ast_schema.cpp
    ${BUCLE_SRC_DIR}/tools/bglab/lab/console.cpp
    ${BUCLE_SRC_DIR}/tools/bglab/lab/grammar_session.cpp
    ${BUCLE_SRC_DIR}/tools/bglab/lab/grammar_sets.cpp
    ${BUCLE_SRC_DIR}/tools/bglab/lab/schema_check.cpp
    ${BUCLE_SRC_DIR}/tools/bglab/lab/source_text.cpp
    ${BUCLE_SRC_DIR}/tools/bglab/lab/tree_layout.cpp
    ${BUCLE_SRC_DIR}/tools/bglab/lab/tree_model.cpp
    ${BUCLE_SRC_DIR}/tools/bglab/lab/tree_picture.cpp
    ${BUCLE_SRC_DIR}/tools/bglab/lab/tree_render.cpp
  )
  bucle_add_win_manifest(bglab)
  # A list is a chain of NEXT links, so the tree walks recurse with its length.
  bucle_add_compiler_stack(bglab)
  bucle_add_win_resource(bglab "${BUCLE_SRC_DIR}/platform/windows/bglab.rc")
  target_include_directories(bglab PRIVATE ${BUCLE_INCLUDE_DIR})
  target_link_libraries(bglab PRIVATE
    cxxopts
    bucle::parser
    bucle::lexer
    bucle::syntax
    bucle::ast_engine
    bucle::ast_core
    bucle_cli_version
  )
  set_target_properties(bglab PROPERTIES FOLDER "tools/bglab")
endif()


# =============================
# The parser fixture (BUCLE/PARSER-2) - test only, never installed
# =============================
# `bucle gen`, as just built, generates a parser from the fixture grammar under
# tests/parser into this build tree, and one driver links it with the dynamic
# CodeParser to parse every fixture source both ways and compare them
# (tests/parser/run_parser_fixture.py). No shipped language may use the shapes
# the fixture holds, so this is where a generated parser runs a Fork.
if(BUCLE_BUILD_TOOLS)
  set(_PF_SRC "${PROJECT_SOURCE_DIR}/tests/parser/fixture")
  set(_PF_OUT "${CMAKE_BINARY_DIR}/parser_fixture")
  set(_PF_GEN
    "${_PF_OUT}/gen/lexer/src/parserfix_lexspec.cpp"
    "${_PF_OUT}/gen/parser/src/parserfix_parser.cpp"
    "${_PF_OUT}/gen/parser/src/rules/parserfix.cpp"
  )
  add_custom_command(
    OUTPUT ${_PF_GEN}
    COMMAND ${CMAKE_COMMAND} -E make_directory "${_PF_OUT}"
    COMMAND $<TARGET_FILE:bucle> gen -L "${_PF_SRC}" --language parserfix
    WORKING_DIRECTORY "${_PF_OUT}"
    DEPENDS bucle
            "${_PF_SRC}/parserfix/manifest.json"
            "${_PF_SRC}/parserfix/parserfix.bg"
    COMMENT "Generating the parser fixture (BUCLE/PARSER-2)"
    VERBATIM
  )
  add_executable(bucle_parser_fixture
    ${PROJECT_SOURCE_DIR}/tests/parser/driver/parser_fixture_main.cpp
    ${_PF_GEN}
  )
  # Parses as deep as a compiler does, so it takes the compiler's stack.
  bucle_add_compiler_stack(bucle_parser_fixture)
  target_include_directories(bucle_parser_fixture PRIVATE
    ${BUCLE_INCLUDE_DIR}
    "${_PF_OUT}/gen/lexer/include"
    "${_PF_OUT}/gen/parser/include"
    "${_PF_OUT}/gen/parser/src"
  )
  target_link_libraries(bucle_parser_fixture PRIVATE
    bucle::parser
    bucle::lexer
    bucle::syntax
    bucle::ast_engine
    bucle::ast_core
    bucle_utils
  )
  set_target_properties(bucle_parser_fixture PROPERTIES FOLDER "tests/parser")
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
# =============================
# BUCHAR/7-2D - fixture providers
# =============================
#
# Repository-owned stand-ins for a third-party adapter, and the reason 7-2D is
# complete and mergeable before SuperLU or oneMKL is downloaded. They make the
# provider registry's failure paths EXECUTABLE: a wrong ABI version, a wrong
# structure size, a hole in the table, a capability advertised and declined, a
# failure inside each lifecycle phase, a provider that leaks, and a library that
# is not a provider at all.
#
# MODULE rather than SHARED because nothing links against them: they are opened
# by name at run time, exactly as a real pack is. They land in the build tree's
# own providers/fixtures/ directory and NEVER beside bucle.exe - a fixture the
# compiler could reach would let a test pass because a developer installation
# happened to supply a DLL, which is the failure the whole discovery policy
# exists to prevent.
#
# They are built unconditionally, and that is not the "external-provider root"
# both presets must configure without: a fixture is repository source with no
# vendor SDK behind it, and one that had to be enabled by hand would be a lane
# that silently stops running.
set(_BUCLE_FIXTURE_DIR "${CMAKE_CURRENT_BINARY_DIR}/providers/fixtures")

# The fixtures are C and this project enables CXX alone, so they are built by a
# custom command with the same private clang the runtime fragments use, rather
# than by enable_language(C). Two reasons, and the second is the real one: it
# keeps a build-wide language set from changing for the sake of eight test
# artifacts, and it guarantees a fixture is compiled by exactly the toolchain
# the program it will be loaded into was compiled by. A DLL from another ABI
# must never enter a build tree.
set(_BUCLE_FIXTURE_CLANG "${CMAKE_C_COMPILER}")
if(NOT _BUCLE_FIXTURE_CLANG)
  set(_BUCLE_FIXTURE_CLANG
      "${_BUCLE_CLANG_DIR}/x86_64-w64-mingw32-clang${CMAKE_EXECUTABLE_SUFFIX}")
endif()

# bucle_provider_fixture(<name> KIND <FIXTURE_*> [NO_DLLMAIN] [LINK_KERNEL])
#
# LINK_KERNEL makes the fixture import buchar_direct_fixture_kernel.dll, which
# is what turns it into a provider with a dependent library to resolve.
function(bucle_provider_fixture NAME)
  cmake_parse_arguments(_FIX "NO_DLLMAIN;LINK_KERNEL" "KIND" "" ${ARGN})
  set(_dll "${_BUCLE_FIXTURE_DIR}/buchar_direct_${NAME}_v1.dll")
  set(_extra "")
  if(_FIX_NO_DLLMAIN)
    set(_extra -DFIXTURE_NO_DLLMAIN)
  endif()
  set(_link "")
  set(_link_depends "")
  if(_FIX_LINK_KERNEL)
    set(_link -L "${_BUCLE_FIXTURE_DIR}" -lbuchar_direct_fixture_kernel)
    set(_link_depends "${_BUCLE_FIXTURE_KERNEL_IMPLIB}")
  endif()
  add_custom_command(
    OUTPUT  "${_dll}"
    COMMAND ${CMAKE_COMMAND} -E make_directory "${_BUCLE_FIXTURE_DIR}"
    COMMAND "${_BUCLE_FIXTURE_CLANG}"
            -std=c17 -O2 -shared
            -I "${CMAKE_SOURCE_DIR}/languages/buchar/providers"
            "-DFIXTURE_KIND=${_FIX_KIND}"
            "-DFIXTURE_NAME=\"${NAME}\""
            ${_extra}
            "${CMAKE_SOURCE_DIR}/tests/providers/buchar_direct_fixture.c"
            -o "${_dll}"
            ${_link}
    DEPENDS "${CMAKE_SOURCE_DIR}/tests/providers/buchar_direct_fixture.c"
            "${CMAKE_SOURCE_DIR}/languages/buchar/providers/buchar_direct_provider_v1.h"
            ${_link_depends}
    COMMENT "Building provider fixture ${NAME} -> buchar_direct_${NAME}_v1.dll"
    VERBATIM
  )
  add_custom_target(buchar_direct_fixture_${NAME} ALL DEPENDS "${_dll}")
  set_target_properties(buchar_direct_fixture_${NAME} PROPERTIES
                        FOLDER "tests/providers")
endfunction()

# BUCHAR/7-2E - the dependent library the `dependent` fixture imports.
#
# A pack that ships a vendor runtime beside its adapter relies on
# LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR: the adapter's own directory is searched for
# its dependencies, and the working directory and %PATH% are not. Nothing tested
# that, because the SuperLU adapter links its vendor statically and so has no
# dependent library at all. This gives the fixtures one that this repository
# owns, so the property is executable with no vendor SDK anywhere.
#
# Built with an import library, because the consumer must carry a real IMPORT -
# a dependency resolved by the loader rather than by a symbol lookup the fixture
# could have handled itself.
set(_BUCLE_FIXTURE_KERNEL_DLL
    "${_BUCLE_FIXTURE_DIR}/buchar_direct_fixture_kernel.dll")
set(_BUCLE_FIXTURE_KERNEL_IMPLIB
    "${_BUCLE_FIXTURE_DIR}/libbuchar_direct_fixture_kernel.dll.a")
add_custom_command(
  OUTPUT  "${_BUCLE_FIXTURE_KERNEL_DLL}" "${_BUCLE_FIXTURE_KERNEL_IMPLIB}"
  COMMAND ${CMAKE_COMMAND} -E make_directory "${_BUCLE_FIXTURE_DIR}"
  COMMAND "${_BUCLE_FIXTURE_CLANG}"
          -std=c17 -O2 -shared
          "${CMAKE_SOURCE_DIR}/tests/providers/buchar_direct_fixture_kernel.c"
          -o "${_BUCLE_FIXTURE_KERNEL_DLL}"
          "-Wl,--out-implib,${_BUCLE_FIXTURE_KERNEL_IMPLIB}"
  DEPENDS "${CMAKE_SOURCE_DIR}/tests/providers/buchar_direct_fixture_kernel.c"
  COMMENT "Building provider fixture dependency -> buchar_direct_fixture_kernel.dll"
  VERBATIM
)
add_custom_target(buchar_direct_fixture_kernel ALL
                  DEPENDS "${_BUCLE_FIXTURE_KERNEL_DLL}")
set_target_properties(buchar_direct_fixture_kernel PROPERTIES
                      FOLDER "tests/providers")

bucle_provider_fixture(good        KIND 0)
bucle_provider_fixture(badversion  KIND 1)
bucle_provider_fixture(badsize     KIND 2)
bucle_provider_fixture(nullslot    KIND 3)
bucle_provider_fixture(overclaim   KIND 4)
bucle_provider_fixture(failphase   KIND 5)
bucle_provider_fixture(leaky       KIND 6)
bucle_provider_fixture(notprovider KIND 7)
bucle_provider_fixture(dependent   KIND 8 LINK_KERNEL)

add_custom_target(buchar_direct_fixtures DEPENDS
  buchar_direct_fixture_good
  buchar_direct_fixture_badversion
  buchar_direct_fixture_badsize
  buchar_direct_fixture_nullslot
  buchar_direct_fixture_overclaim
  buchar_direct_fixture_failphase
  buchar_direct_fixture_leaky
  buchar_direct_fixture_notprovider
  buchar_direct_fixture_dependent
  buchar_direct_fixture_kernel)

# =============================
# BUCHAR/7-2E - the SuperLU provider adapter
# =============================
#
# OPT-IN, and absent from every ordinary build. Both release presets must
# configure and build with every external-provider root absent, so this target
# exists only when a packager names one explicitly. There is no discovery here:
# no find_package, no %PATH% search, no default location. A provider that got
# built because an SDK happened to be installed somewhere is the same defect as
# a provider that got LOADED because a DLL happened to be adjacent.
#
# The root is the `devel/` tree of a locally built sequential SuperLU, which the
# documented recipe puts under
# out/providers/superlu/<version>/<target>/devel/. SuperLU itself is never in
# this repository - not its source, not its headers, not its archives - and
# neither is the adapter this builds.
#
# The DLL lands in the build tree beside the fixtures rather than beside
# bucle.exe, for the reason the fixtures do: a provider the compiler could reach
# would let a test pass because a developer installation supplied a DLL.
set(BUCHAR_SUPERLU_ROOT "" CACHE PATH
    "Absolute path to the devel/ tree of a locally built sequential SuperLU. \
Empty leaves the SuperLU adapter unbuilt, which is the default.")

if(BUCHAR_SUPERLU_ROOT)
  set(_BUCLE_SUPERLU_DIR "${CMAKE_CURRENT_BINARY_DIR}/providers/superlu")
  set(_slu_include "${BUCHAR_SUPERLU_ROOT}/include")
  set(_slu_lib "${BUCHAR_SUPERLU_ROOT}/lib")

  # Configure-time validation of the one root we were handed. Each of these
  # would otherwise surface as a confusing compile or link failure.
  if(NOT EXISTS "${_slu_include}/slu_ddefs.h")
    message(FATAL_ERROR
      "BUCHAR_SUPERLU_ROOT=${BUCHAR_SUPERLU_ROOT} has no include/slu_ddefs.h. "
      "It must be the devel/ tree of an INSTALLED SuperLU, not its source or "
      "build directory.")
  endif()
  # BUCHAR/7-2E2: the adapter links the SHARED SuperLU through its import
  # library, and the pack ships `libsuperlu.dll` beside the adapter. The import
  # library is not something SuperLU's own install produces - the packaging
  # script links it, merging SuperLU and its internal CBLAS into one DLL - so a
  # root holding only the static archives is an incompletely prepared root
  # rather than a differently configured one, and the message says so.
  # The shared SuperLU itself is a REDISTRIBUTABLE and lives in the root's
  # sibling `redist/`, which is where the documented layout puts runtime files.
  # It is copied beside the adapter in the build tree, so that directory is a
  # complete, runnable provider - without it, pointing
  # BUCHAR_DIRECT_PROVIDER at the freshly built adapter would fail to load with
  # no symptom other than an unavailable provider.
  get_filename_component(_slu_redist "${BUCHAR_SUPERLU_ROOT}/../redist" ABSOLUTE)
  set(_slu_runtime "${_slu_redist}/libsuperlu.dll")
  if(NOT EXISTS "${_slu_runtime}")
    message(FATAL_ERROR
      "BUCHAR_SUPERLU_ROOT=${BUCHAR_SUPERLU_ROOT} has no sibling "
      "redist/libsuperlu.dll. It is linked by "
      "src/scripts/windows/providers/build_superlu_provider.ps1 alongside the "
      "import library.")
  endif()
  if(NOT EXISTS "${_slu_lib}/libsuperlu.dll.a")
    message(FATAL_ERROR
      "BUCHAR_SUPERLU_ROOT=${BUCHAR_SUPERLU_ROOT} has no lib/libsuperlu.dll.a. "
      "That import library is produced by "
      "src/scripts/windows/providers/build_superlu_provider.ps1, which links "
      "SuperLU and its internal CBLAS into one shared library. Run it rather "
      "than pointing this at a plain SuperLU install.")
  endif()
  # The adapter carries an #error for this too; catching it here says which
  # root is wrong instead of which line of C is.
  file(READ "${_slu_include}/superlu_config.h" _slu_config)
  if(NOT _slu_config MATCHES "define[ \t]+XSDK_INDEX_SIZE[ \t]+64")
    message(FATAL_ERROR
      "BUCHAR_SUPERLU_ROOT=${BUCHAR_SUPERLU_ROOT} was not configured with "
      "XSDK_INDEX_SIZE=64. BUCHAR indices are i64 and 7-2E requires the "
      "64-bit-index build so no index narrowing is needed.")
  endif()

  # The version reaches the provider table and the pack manifest from SuperLU's
  # own pkg-config file, so nobody maintains it by hand in two places.
  set(_slu_version "unknown")
  if(EXISTS "${_slu_lib}/pkgconfig/superlu.pc")
    file(READ "${_slu_lib}/pkgconfig/superlu.pc" _slu_pc)
    if(_slu_pc MATCHES "Version:[ \t]*([0-9][^\r\n]*)")
      string(STRIP "${CMAKE_MATCH_1}" _slu_version)
    endif()
  endif()
  set(BUCHAR_SUPERLU_VERSION "${_slu_version}" CACHE INTERNAL
      "SuperLU version behind the built adapter" FORCE)

  # C, by the same private clang the fixtures and the runtime fragments use, for
  # the same two reasons: the build-wide language set stays CXX-only, and the
  # adapter is compiled by exactly the toolchain the program that will load it
  # was compiled by.
  set(_slu_dll "${_BUCLE_SUPERLU_DIR}/buchar_direct_superlu_v1.dll")
  add_custom_command(
    OUTPUT  "${_slu_dll}"
    COMMAND ${CMAKE_COMMAND} -E make_directory "${_BUCLE_SUPERLU_DIR}"
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
            "${_slu_runtime}" "${_BUCLE_SUPERLU_DIR}/libsuperlu.dll"
    COMMAND "${_BUCLE_FIXTURE_CLANG}"
            -std=c17 -O2 -Wall -Wextra -shared
            # BUCLE/REPRO-1, by BUCHAR/INSTALL-2B's rule: anything compiled
            # from source under this repository's control takes a prefix map.
            # This adapter is ours rather than vendored, and it scans clean
            # today only because its source happens to use no __FILE__ - one
            # assert or one diagnostic carrying it would put the absolute
            # worktree path in a shipped DLL, measured. bucle_add_runtime_
            # fragment applies the same flag for the same reason; this compile
            # does not go through it, so it states the flag itself. No
            # WORKING_DIRECTORY dance is needed here: clang records a
            # source_filename only into bitcode, and this compiles straight
            # to a DLL.
            -ffile-prefix-map=${CMAKE_SOURCE_DIR}=.
            -I "${CMAKE_SOURCE_DIR}/languages/buchar/providers"
            -I "${_slu_include}"
            "-DBUCHAR_DIRECT_SUPERLU_VERSION=\"${_slu_version}\""
            "${CMAKE_SOURCE_DIR}/providers/superlu/buchar_direct_superlu.c"
            -o "${_slu_dll}"
            -L "${_slu_lib}" -lsuperlu -lm
    # The vendor import library is a dependency too, not just the sources.
    # Without it a relinked SuperLU leaves the adapter untouched and `ninja`
    # reports no work to do, so the shipped adapter silently keeps whatever
    # import table it was first linked against.
    DEPENDS "${CMAKE_SOURCE_DIR}/providers/superlu/buchar_direct_superlu.c"
            "${CMAKE_SOURCE_DIR}/languages/buchar/providers/buchar_direct_provider_v1.h"
            "${_slu_lib}/libsuperlu.dll.a"
            "${_slu_runtime}"
    COMMENT "Building SuperLU ${_slu_version} adapter -> buchar_direct_superlu_v1.dll"
    VERBATIM
  )
  add_custom_target(buchar_direct_superlu ALL DEPENDS "${_slu_dll}")
  set_target_properties(buchar_direct_superlu PROPERTIES
                        FOLDER "providers")
  message(STATUS
    "BUCHAR/7-2E: SuperLU ${_slu_version} adapter enabled from ${BUCHAR_SUPERLU_ROOT}")
else()
  message(STATUS
    "BUCHAR/7-2E: SuperLU adapter not built (BUCHAR_SUPERLU_ROOT is unset)")
endif()

# =============================
# BUCHAR/7-2F - optional external provider adapters
# =============================
#
# One include() per adapter, each guarded by its own opt-in cache variable and
# adding no target when that variable is unset. They sit at the very end because
# an adapter depends on nothing else here: it links against a vendor SDK and the
# frozen provider ABI header, never against a BUCLE target.
include("${CMAKE_SOURCE_DIR}/providers/onemkl/onemkl.cmake")

# =============================
# BUCHAR/INSTALL-2 - the install image
# =============================
#
# DG-INSTALL-2-A. The image's contents are stated in
# tests/packaging/install_set.py and these rules are GENERATED from it. The
# alternative - seven install() blocks written here - was declined because the
# image already had five authorities and one blind spot: the standard library
# was stated nowhere, and grew by four modules between DG-INSTALL-1-H and this
# phase without anyone deciding. Canonical input, derived output and a
# staleness gate is this repository's central pattern, and packaging is not an
# exception to it.
#
# DG-INSTALL-1-B, flat: buchar.exe, lib/targets/, languages/buchar/stdlib/,
# docs/, examples/, editors/ and licenses/ all sit in the executable's own
# directory, because every exe-relative lookup already resolves that way and
# none of them changes.

set(BUCHAR_INSTALL_SET "${CMAKE_SOURCE_DIR}/tests/packaging/install_set.py")

# install(DIRECTORY) accepts no generator expression and
# CMAKE_RUNTIME_OUTPUT_DIRECTORY carries $<CONFIG>, so the staged sysroot and
# licence directories need a configure-time path. Both release presets are
# single-config Ninja, where CMAKE_BUILD_TYPE resolves it. A multi-config
# generator would need install(CODE) and CMAKE_INSTALL_CONFIG_NAME instead;
# refusing is better than silently resolving to a directory that is not there.
if(CMAKE_CONFIGURATION_TYPES)
  message(FATAL_ERROR
    "BUCHAR/INSTALL-2: the install image assumes a single-config generator. "
    "CMakePresets.json defines only Ninja Release presets.")
endif()
set(BUCHAR_IMAGE_STAGE_DIR "${CMAKE_BINARY_DIR}/bin/${CMAKE_BUILD_TYPE}")

# out/install/<version>-buchar/ is the default S2 names, and only a default: a
# `cmake --install <dir> --prefix <elsewhere>` still decides for itself, which
# is what the relocation and non-ASCII-directory cases in S3 rely on.
#
# CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT alone is not enough, and the way
# it fails is worth recording: it is set on the FIRST configure only, so a
# build tree that already existed when these rules arrived keeps CMake's own
# default - "C:/Program Files (x86)/buchar" - and `cmake --install` then fails
# for want of administrative privileges, on a per-user product that needs
# none. The help string is what distinguishes CMake's default from a value the
# maintainer chose: a -D on the command line replaces it.
#
# This rule's own help string re-sets it too (BUCHAR/INSTALL-9). The version
# now moves with the release number, so a default written once would keep
# naming the day the tree was first configured.
get_property(_BUCHAR_PREFIX_HELP CACHE CMAKE_INSTALL_PREFIX PROPERTY HELPSTRING)
if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT
   OR _BUCHAR_PREFIX_HELP STREQUAL
      "Install path prefix, prepended onto install directories."
   OR _BUCHAR_PREFIX_HELP STREQUAL
      "Where cmake --install stages the BUCHAR image")
  set(CMAKE_INSTALL_PREFIX "${CMAKE_SOURCE_DIR}/out/install/${BUCLE_BUILD_VERSION}-buchar"
      CACHE PATH "Where cmake --install stages the BUCHAR image" FORCE)
endif()
message(STATUS "BUCHAR install image: ${CMAKE_INSTALL_PREFIX}")

set(_BUCHAR_INSTALL_RULES "${CMAKE_BINARY_DIR}/gen/install_rules.cmake")
execute_process(
  COMMAND "${Python3_EXECUTABLE}" "${BUCHAR_INSTALL_SET}"
          --cmake "${_BUCHAR_INSTALL_RULES}"
  WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
  RESULT_VARIABLE _BUCHAR_RULES_RC
  OUTPUT_VARIABLE _BUCHAR_RULES_LOG
  ERROR_VARIABLE  _BUCHAR_RULES_LOG)
if(NOT _BUCHAR_RULES_RC EQUAL 0)
  message(FATAL_ERROR
    "BUCHAR/INSTALL-2: generating the install rules failed.\n${_BUCHAR_RULES_LOG}")
endif()

# The inventory is canonical input, so editing it re-runs configure. Without
# this a removed component would keep installing from a stale generated file,
# which is the one failure mode a generated build rule has that a written one
# does not. shipped_docs.py joins it because the examples component's bundle
# list is read from there.
set_property(DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS
  "${BUCHAR_INSTALL_SET}"
  "${CMAKE_SOURCE_DIR}/tests/docs/shipped_docs.py")

include("${_BUCHAR_INSTALL_RULES}")

# ---- S4: the portable archive ----
#
# Relocatability is designed in rather than added, so the archive is the image
# zipped and nothing else. The Inno Setup generator BUCHAR/INSTALL-3 adds sits
# beside this one and consumes the same components, which is DG-INSTALL-1-D's
# whole reason for choosing CPack over a hand-written installer script.
set(CPACK_PACKAGE_NAME              "buchar")
set(CPACK_PACKAGE_VENDOR            "Pavel Mokry")
set(CPACK_PACKAGE_VERSION           "${BUCLE_BUILD_VERSION}")
# CPack defaults the parts from project(), whose patch is not hand-set any more.
set(CPACK_PACKAGE_VERSION_PATCH     "${_bucle_version_patch}")
set(CPACK_PACKAGE_FILE_NAME         "buchar-${BUCLE_BUILD_VERSION}-win-x64")
set(CPACK_PACKAGE_INSTALL_DIRECTORY "Buchar")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "${PROJECT_DESCRIPTION}")
set(CPACK_RESOURCE_FILE_LICENSE     "${CMAKE_SOURCE_DIR}/LICENSE")
set(CPACK_PACKAGE_DIRECTORY         "${CMAKE_SOURCE_DIR}/out/package")
set(CPACK_GENERATOR                 "ZIP;INNOSETUP")
set(CPACK_COMPONENTS_ALL            ${BUCHAR_IMAGE_COMPONENTS})
# One archive holding the whole image, not one per component: a portable
# BUCHAR is a single directory a reader unzips and runs, and a component split
# would make them assemble it.
set(CPACK_ARCHIVE_COMPONENT_INSTALL OFF)
set(CPACK_MONOLITHIC_INSTALL        OFF)

# =============================
# BUCHAR/INSTALL-3 - the Windows installer (S5)
# =============================
#
# DG-INSTALL-1-D chose CPack's Inno Setup generator over a hand-written
# installer script for one reason: it consumes S2's components directly. So
# the components, their titles, their REQUIRED flags and their files are not
# restated here - they are still tests/packaging/install_set.py's, reaching
# the installer through the same macro the ZIP uses. What this block adds is
# the behaviour that generator has no model for, and only that.
#
# DG-INSTALL-1-C, per-user and no elevation: %LOCALAPPDATA%\Programs\Buchar,
# upgraded in place, with PrivilegesRequired=lowest so no UAC dialog can
# appear. It works on a machine whose user cannot elevate, which is an
# ordinary condition in an institution.

# The oneMKL file list the optional direct-solver step stages, generated into
# Pascal from the module providers/onemkl/stage_pack.py imports. This resolves
# the obligation DG-INSTALL-1-E left when it was amended: the list is measured
# once and derived twice, rather than copied into the installer by hand. The
# finding that makes it worth a generator is that a missing CPU kernel
# segfaults on the first factorization rather than diagnosing.
set(_BUCHAR_ONEMKL_PAS "${CMAKE_BINARY_DIR}/gen/onemkl_files.pas")
execute_process(
  COMMAND "${Python3_EXECUTABLE}"
          "${CMAKE_SOURCE_DIR}/providers/onemkl/runtime_files.py"
          --iss "${_BUCHAR_ONEMKL_PAS}"
  WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
  RESULT_VARIABLE _BUCHAR_ONEMKL_RC
  OUTPUT_VARIABLE _BUCHAR_ONEMKL_LOG
  ERROR_VARIABLE  _BUCHAR_ONEMKL_LOG)
if(NOT _BUCHAR_ONEMKL_RC EQUAL 0)
  message(FATAL_ERROR
    "BUCHAR/INSTALL-3: generating the oneMKL file list failed.\n"
    "${_BUCHAR_ONEMKL_LOG}")
endif()
set_property(DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS
  "${CMAKE_SOURCE_DIR}/providers/onemkl/runtime_files.py")

# CPack writes every CPACK_* value into CPackConfig.cmake and re-parses that
# file, so a Windows path reaches the CMake language twice. Without this,
# "{localappdata}\Programs" comes back as an invalid escape sequence \P and
# the directive is silently wrong. This is the documented escaping problem;
# CPACK_VERBATIM_VARIABLES is its documented answer.
set(CPACK_VERBATIM_VARIABLES YES)

set(CPACK_INNOSETUP_INSTALL_ROOT        "{localappdata}\\Programs")
set(CPACK_INNOSETUP_ALLOW_CUSTOM_DIRECTORY ON)
set(CPACK_INNOSETUP_USE_MODERN_WIZARD   ON)
set(CPACK_INNOSETUP_CREATE_UNINSTALL_LINK ON)
set(CPACK_INNOSETUP_PROGRAM_MENU_FOLDER "BUCHAR")
set(CPACK_INNOSETUP_ICON_FILE           "${CMAKE_SOURCE_DIR}/graphics/icons/buchar.ico")

# The two Start-menu entries S5 owes. Both are fixed relative paths from the
# executable, which is the whole of DG-INSTALL-1-B's flat layout applied to
# documentation: a shortcut and any path the compiler prints agree without
# either learning a second place to look.
set(CPACK_INNOSETUP_MENU_LINKS
    "docs/index.html"
    "BUCHAR documentation"
    "docs/languages/buchar/user/getting_started.html"
    "Getting started with BUCHAR")

# A fixed AppId is what makes an upgrade an upgrade: Inno finds the previous
# installation by this GUID, reuses its directory and its task selections, and
# installs over it. Changing it would strand every earlier install as a second
# entry in Apps & features, so it is a constant and never derived from the
# version.
# Stated once and spelled twice: Inno's AppId directive escapes a leading
# brace by doubling it, while the uninstall registry key the installer reads
# to recognise an upgrade carries the plain GUID. Deriving both from one
# variable is what stops the two drifting.
set(_BUCHAR_APP_GUID "{D9743237-8168-426D-98D8-D0109BDD4B2E}")
set(CPACK_INNOSETUP_SETUP_AppId            "{${_BUCHAR_APP_GUID}")
set(CPACK_INNOSETUP_SETUP_PrivilegesRequired "lowest")
# Inno broadcasts WM_SETTINGCHANGE at the end of install and uninstall when
# this is set, which is what makes the PATH entry visible to a shell opened
# afterwards without a sign-out. The registration itself is in the [Code]
# file, in both directions, so the two halves sit together.
set(CPACK_INNOSETUP_SETUP_ChangesEnvironment "yes")
# BUCHAR/INSTALL-7, the same broadcast for the file types: Inno calls
# SHChangeNotify(SHCNE_ASSOCCHANGED) at the end of install and uninstall, so
# Explorer redraws .bu, .buex and .bud with the icons the [Registry] section
# registered - or without them - instead of serving its icon cache.
set(CPACK_INNOSETUP_SETUP_ChangesAssociations "yes")
# The installer's file name is set per generator, in the project config file
# below, because CPack derives both Inno's OutputBaseFilename and the file it
# copies out afterwards from CPACK_PACKAGE_FILE_NAME. Setting the directive
# alone makes the two disagree.
set(CPACK_PROJECT_CONFIG_FILE
    "${CMAKE_SOURCE_DIR}/src/scripts/windows/packaging/cpack_project_config.cmake")
set(CPACK_INNOSETUP_SETUP_AppPublisher     "${CPACK_PACKAGE_VENDOR}")
set(CPACK_INNOSETUP_SETUP_VersionInfoVersion "${BUCLE_BUILD_FILE_VERSION}")
set(CPACK_INNOSETUP_SETUP_UninstallDisplayIcon "{app}\\buchar.exe")
set(CPACK_INNOSETUP_SETUP_Compression      "lzma2/max")
set(CPACK_INNOSETUP_SETUP_SolidCompression "yes")
# --- OTHER/SIGN-1 G3: the installer compiler, and signing ---
#
# **The installer's compiler is declared rather than inherited.** CPack
# resolves `ISCC` through the registry, and this machine now has Inno Setup
# 6.7.3 and 7.1.0 both registered - so without this the release compiler is
# whichever Windows answers with, recorded nowhere. 6.x is pinned because it
# is the line BUCHAR/INSTALL-3 validated; moving to 7.x is its own piece of
# work with the S6 gate as its acceptance test, not a side effect of a phase
# about signatures.
set(BUCHAR_INNOSETUP_ISCC
    "C:/Program Files (x86)/Inno Setup 6/ISCC.exe"
    CACHE FILEPATH
    "The Inno Setup compiler the release installer is built with")
if(EXISTS "${BUCHAR_INNOSETUP_ISCC}")
  set(CPACK_INNOSETUP_EXECUTABLE "${BUCHAR_INNOSETUP_ISCC}")
  message(STATUS "BUCHAR installer compiler: ${BUCHAR_INNOSETUP_ISCC}")
else()
  # Not fatal: a contributor's machine may have Inno Setup elsewhere or not at
  # all, and only a release needs it. CPack's own lookup stays as the
  # fallback, and the status line says the choice was not this build's.
  message(STATUS
    "BUCHAR installer compiler: ${BUCHAR_INNOSETUP_ISCC} is absent; "
    "CPack will resolve ISCC itself")
endif()

# **Signing is opt-in and a build never requires a key.** With no thumbprint
# the installer is built unsigned and every check still passes; that is the
# phase constraint, not a convenience. The thumbprint is a public value, so
# naming it in a cache variable puts no credential in the build - the private
# key stays non-exportable in the signer's own certificate store, and nothing
# here can reach it.
set(BUCHAR_SIGN_THUMBPRINT "" CACHE STRING
    "SHA-1 thumbprint of the code-signing certificate, or empty for an unsigned build")
set(BUCHAR_SIGN_TIMESTAMP_URL "http://timestamp.digicert.com" CACHE STRING
    "RFC 3161 timestamp authority")

if(BUCHAR_SIGN_THUMBPRINT)
  # Resolved at configure time so a missing signtool is a configure error
  # naming the remedy, rather than an ISCC failure naming a command it could
  # not run.
  find_program(BUCHAR_SIGNTOOL
    NAMES signtool
    PATHS "$ENV{ProgramFiles\(x86\)}/Windows Kits/10/bin"
          "$ENV{ProgramFiles}/Windows Kits/10/bin"
    PATH_SUFFIXES 10.0.26100.0/x64 10.0.22621.0/x64 10.0.22000.0/x64
                  10.0.20348.0/x64 10.0.19041.0/x64 x64
    DOC "Windows SDK signtool.exe, for signing the installer")
  if(NOT BUCHAR_SIGNTOOL)
    message(FATAL_ERROR
      "BUCHAR_SIGN_THUMBPRINT is set but signtool.exe was not found.\n"
      "Install the Windows SDK component 'Windows SDK Signing Tools for "
      "Desktop Apps', or set BUCHAR_SIGNTOOL to a signtool.exe.\n"
      "Clear BUCHAR_SIGN_THUMBPRINT to build an unsigned installer.")
  endif()

  # Inno's own placeholders, not CMake's: $q is a quote and $f the file being
  # signed. Both the tool path and the file are quoted because either can
  # contain a space, and a signing command that silently signs the wrong path
  # is worse than one that fails.
  # The whole /S switch is ONE argument and must reach ISCC as one. CPack
  # quotes the options it generates itself but passes these through raw, so
  # without the embedded quotes the shell splits on the spaces and ISCC reads
  # `sign`, `/sha1` and the rest as further script filenames - it fails with
  # "You may not specify more than one script filename", which names neither
  # signing nor the argument. This is the escaping problem the CPack
  # documentation warns about, in its least legible form.
  #
  # Backslashes because signtool is handed this path by Inno rather than by a
  # shell, and CMake's own separator is not what Windows tooling expects here.
  file(TO_NATIVE_PATH "${BUCHAR_SIGNTOOL}" _BUCHAR_SIGNTOOL_NATIVE)
  set(CPACK_INNOSETUP_EXECUTABLE_ARGUMENTS
      "\"/Sbuchar=$q${_BUCHAR_SIGNTOOL_NATIVE}$q sign /sha1 ${BUCHAR_SIGN_THUMBPRINT} /fd sha256 /tr ${BUCHAR_SIGN_TIMESTAMP_URL} /td sha256 $q$f$q\"")
  set(CPACK_INNOSETUP_SETUP_SignTool "buchar")
  # DG-SIGN-1-C: the uninstaller is an executable the user runs later, on a
  # machine where this publisher was already trusted. Inno generates it, so
  # only Inno can sign it.
  set(CPACK_INNOSETUP_SETUP_SignedUninstaller "yes")
  # BUCHAR/INSTALL-4, DG-INSTALL-4-D: the payload. CPack stages its own copy
  # of the install rules' output per generator, so an image signed after
  # `cmake --install` never reaches either package; the files that ship are
  # signed where CPack staged them, before it compresses them. The CPACK_
  # prefix is what carries a value into CPackConfig.cmake for the hook.
  set(CPACK_PRE_BUILD_SCRIPTS
      "${CMAKE_SOURCE_DIR}/src/scripts/windows/packaging/cpack_sign_payload.cmake")
  set(CPACK_BUCHAR_SIGN_SCRIPT
      "${CMAKE_SOURCE_DIR}/src/scripts/windows/packaging/sign_image.ps1")
  set(CPACK_BUCHAR_SIGN_THUMBPRINT     "${BUCHAR_SIGN_THUMBPRINT}")
  set(CPACK_BUCHAR_SIGN_TIMESTAMP_URL  "${BUCHAR_SIGN_TIMESTAMP_URL}")
  set(CPACK_BUCHAR_SIGNTOOL            "${BUCHAR_SIGNTOOL}")
  message(STATUS
    "BUCHAR installer signing: ${BUCHAR_SIGN_THUMBPRINT} via ${BUCHAR_SIGNTOOL}")
else()
  message(STATUS
    "BUCHAR installer signing: off (BUCHAR_SIGN_THUMBPRINT is unset)")
endif()

set(CPACK_INNOSETUP_EXTRA_SCRIPTS
    "${CMAKE_SOURCE_DIR}/src/scripts/windows/packaging/buchar_setup.iss")
# Order matters and is not cosmetic: code files are included at the bottom of
# the script in the order given, and Pascal Script resolves a function only
# after its declaration. The generated list must therefore precede the script
# that reads it.
set(CPACK_INNOSETUP_CODE_FILES
    "${_BUCHAR_ONEMKL_PAS}"
    "${CMAKE_SOURCE_DIR}/src/scripts/windows/packaging/setup_path.pas"
    "${CMAKE_SOURCE_DIR}/src/scripts/windows/packaging/buchar_setup_code.pas")
set(CPACK_INNOSETUP_DEFINE_BucharVsix  "${BUCHAR_VSIX_NAME}")
set(CPACK_INNOSETUP_DEFINE_BucharExe   "buchar")
set(CPACK_INNOSETUP_DEFINE_BucharAppId "${_BUCHAR_APP_GUID}")
set(CPACK_INNOSETUP_DEFINE_BucharDefaultComponents
    "${BUCHAR_INSTALLER_DEFAULT_COMPONENTS}")

# --- CLI/BUCLE-LAB-5: the bglab product ---
#
# DG-BUCLE-LAB-2-A as amended 2026-11-01: bglab is a product of its own, cut
# from this same CPackConfig.cmake with
#
#     cpack --config CPackConfig.cmake -D CPACK_BUCHAR_PRODUCT=bglab
#
# Everything above is BUCHAR's and is the default. These values are what
# differs for bglab, and cpack_project_config.cmake applies them when the
# switch names it; the CPACK_ prefix is what carries them into
# CPackConfig.cmake. The installer compiler, the signing step and the payload
# hook above are not restated, so both products are built and signed the one
# way (DG-BANNER-1-B's two-copies argument).
#
# Its own fixed AppId, for the reason BUCHAR's is fixed: Inno finds an earlier
# installation by it, and a changed one strands that installation.
set(_BGLAB_APP_GUID "{F6CB0248-82E8-4C4C-80EB-5355AA0AA701}")
set(CPACK_BGLAB_COMPONENTS          ${BGLAB_IMAGE_COMPONENTS})
set(CPACK_BGLAB_DEFAULT_COMPONENTS  "${BGLAB_INSTALLER_DEFAULT_COMPONENTS}")
set(CPACK_BGLAB_APP_GUID            "${_BGLAB_APP_GUID}")
# DG-BGLAB-1-C: the .vsix file name of the .bg extension, from install_set.py.
set(CPACK_BGLAB_VSIX_NAME           "${BGLAB_VSIX_NAME}")
set(CPACK_BGLAB_DESCRIPTION_SUMMARY
    "bglab, the BUCLE grammar lab: write an LL(1) grammar and watch it parse")
# BUCLE/GRAPHICS-3: the installer carries the icon bglab.exe carries, as
# BUCHAR's carries buchar.exe's.
set(CPACK_BGLAB_ICON_FILE "${CMAKE_SOURCE_DIR}/graphics/icons/bglab.ico")
set(CPACK_BGLAB_EXTRA_SCRIPTS
    "${CMAKE_SOURCE_DIR}/src/scripts/windows/packaging/bglab_setup.iss")
set(CPACK_BGLAB_CODE_FILES
    "${CMAKE_SOURCE_DIR}/src/scripts/windows/packaging/setup_path.pas"
    "${CMAKE_SOURCE_DIR}/src/scripts/windows/packaging/bglab_setup_code.pas")

include(CPack)
buchar_declare_cpack_components()
