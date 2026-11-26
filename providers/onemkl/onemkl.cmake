# =============================================
# File: providers\onemkl\onemkl.cmake
# =============================================
# This file is part of the Buchar and Bucle Project.
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# BUCHAR language implementation
#
# BUCHAR/7-2F - the Intel oneMKL PARDISO adapter, built only on request.
#
# OPT-IN, ALWAYS. Both release presets must configure and build with every
# external-provider root absent, so BUCHAR_ONEMKL_ROOT is empty by default and
# this file adds no target until someone names an SDK. That is not a
# convenience: a provider target that built whenever a developer happened to
# have oneMKL installed would make the ordinary build depend on what is on one
# machine, and would let a test pass because a developer installation supplied a
# DLL - the same failure the runtime discovery policy exists to prevent.
#
# The adapter is NOT linked into the compiler and NOT a runtime fragment. It is
# a standalone module loaded at run time by a program that shipped it in a pack.
#
# This lives in its own file rather than in the root CMakeLists.txt because
# BUCHAR/7-2E adds a second adapter in the same wave; one include() line per
# adapter keeps two parallel phases off the same lines.

set(BUCHAR_ONEMKL_ROOT "" CACHE PATH
    "Intel oneMKL root (the directory holding include/ and lib/). Empty = do not build the oneMKL PARDISO provider.")

if(NOT BUCHAR_ONEMKL_ROOT)
  message(STATUS
          "BUCHAR direct solver adapter oneMKL PARDISO: not built (BUCHAR_ONEMKL_ROOT is unset)")
  return()
endif()

# Validate at CONFIGURE time, with a fatal error naming the missing file. An
# adapter that failed later, in a custom command, would report a compiler
# diagnostic about a missing header instead of "the root you named is not an
# oneMKL installation".
set(_ONEMKL_HEADER "${BUCHAR_ONEMKL_ROOT}/include/mkl_pardiso.h")
set(_ONEMKL_IMPLIB "${BUCHAR_ONEMKL_ROOT}/lib/mkl_rt.lib")

if(NOT EXISTS "${_ONEMKL_HEADER}")
  message(FATAL_ERROR
          "BUCHAR_ONEMKL_ROOT=${BUCHAR_ONEMKL_ROOT} has no include/mkl_pardiso.h. "
          "It must be the oneMKL root holding include/ and lib/.")
endif()
if(NOT EXISTS "${_ONEMKL_IMPLIB}")
  message(FATAL_ERROR
          "BUCHAR_ONEMKL_ROOT=${BUCHAR_ONEMKL_ROOT} has no lib/mkl_rt.lib. The "
          "adapter links the single dynamic library mkl_rt; a layered or "
          "static-only layout is not supported.")
endif()

# The index width is not configurable and not detected: the adapter calls
# pardiso_64 exclusively, whose arguments are `long long int` whatever the
# MKL_INT interface layer is set to. That is what lets BUCHAR's 64-bit CSR pass
# through with no narrowing anywhere, so there is nothing here to get wrong.
# The check is that the entry point exists at all.
file(READ "${_ONEMKL_HEADER}" _onemkl_header_text)
if(NOT _onemkl_header_text MATCHES "pardiso_64")
  message(FATAL_ERROR
          "BUCHAR_ONEMKL_ROOT=${BUCHAR_ONEMKL_ROOT}: include/mkl_pardiso.h "
          "declares no pardiso_64. The adapter requires the "
          "64-bit PARDISO interface, which is unavailable on IA-32.")
endif()
unset(_onemkl_header_text)

# Built by a custom command with the same private clang the runtime fragments
# and the 7-2D fixtures use, because this project enables CXX alone. The
# stronger reason is unchanged from the fixtures: it guarantees the adapter is
# compiled by exactly the toolchain the program that loads it was compiled by,
# and an artifact from another ABI must never enter a build tree.
set(_ONEMKL_CLANG "${CMAKE_C_COMPILER}")
if(NOT _ONEMKL_CLANG)
  set(_ONEMKL_CLANG
      "${_BUCLE_CLANG_DIR}/x86_64-w64-mingw32-clang${CMAKE_EXECUTABLE_SUFFIX}")
endif()

set(_ONEMKL_DIR "${CMAKE_CURRENT_BINARY_DIR}/providers/onemkl")
set(_ONEMKL_DLL "${_ONEMKL_DIR}/buchar_direct_onemkl_v1.dll")
set(_ONEMKL_SRC "${CMAKE_SOURCE_DIR}/providers/onemkl/buchar_direct_onemkl.c")
set(_ONEMKL_ABI "${CMAKE_SOURCE_DIR}/languages/buchar/providers/buchar_direct_provider_v1.h")

add_custom_command(
  OUTPUT  "${_ONEMKL_DLL}"
  COMMAND ${CMAKE_COMMAND} -E make_directory "${_ONEMKL_DIR}"
  COMMAND "${_ONEMKL_CLANG}"
          -std=c17 -O2 -shared
          # BUCLE/REPRO-1, by BUCHAR/INSTALL-2B's rule - see the identical
          # flag on the SuperLU adapter in CMakeLists.txt for why a compile
          # that does not go through bucle_add_runtime_fragment has to state
          # it itself.
          -ffile-prefix-map=${CMAKE_SOURCE_DIR}=.
          -I "${CMAKE_SOURCE_DIR}/languages/buchar/providers"
          -I "${BUCHAR_ONEMKL_ROOT}/include"
          "${_ONEMKL_SRC}"
          "${_ONEMKL_IMPLIB}"
          -o "${_ONEMKL_DLL}"
  DEPENDS "${_ONEMKL_SRC}" "${_ONEMKL_ABI}"
  COMMENT "Building direct solver adapter oneMKL PARDISO -> buchar_direct_onemkl_v1.dll"
  VERBATIM
)

add_custom_target(buchar_direct_onemkl ALL DEPENDS "${_ONEMKL_DLL}")
set_target_properties(buchar_direct_onemkl PROPERTIES FOLDER "providers")

message(STATUS
        "BUCHAR direct solver adapter oneMKL PARDISO: building from ${BUCHAR_ONEMKL_ROOT}")
