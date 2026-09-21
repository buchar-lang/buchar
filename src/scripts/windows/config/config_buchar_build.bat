@echo off
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

rem ============================================================================
rem Buchar build configuration setter
rem Location: src\scripts\windows\config\config_buchar_build.bat
rem Run from this directory (or anywhere) to set env vars used by your scripts.
rem ============================================================================

rem --- Resolve repo root (four levels up from this script) --------------------
set "SCRIPT_DIR=%~dp0"
pushd "%SCRIPT_DIR%\..\..\..\.."
set "BUCHAR_ROOT=%CD%"
popd

rem --- LLVM-MinGW release build tree -----------------------------------------
rem Use llvm-mingw-release-stable-win for the submitted language sources.
set "BUCHAR_PRESET=llvm-mingw-release-dev-win"

rem Multi-config build type used by MSVC/Ninja Multi-Config
set "BUCHAR_CONFIG=Release"

rem Optional: force a generator (leave empty to use preset/default)
rem Common choices:
rem   "Ninja Multi-Config"
rem   "Visual Studio 17 2022"
set "BUCHAR_GENERATOR=Ninja Multi-Config"

rem --- Build & binary locations (derived) ------------------------------------
set "BUCHAR_BUILD_DIR=%BUCHAR_ROOT%\out\build\%BUCHAR_PRESET%"
set "BUCHAR_BIN_DIR=%BUCHAR_BUILD_DIR%\bin\%BUCHAR_CONFIG%"
set "BUCHAR_EXE=%BUCHAR_BIN_DIR%\bucle.exe"

rem --- Generated outputs root -------------------------------------------------
set "BUCHAR_OUT_GEN=%BUCHAR_ROOT%\out\generated"

rem --- Language packs to compile into CLI (semicolon-separated) --------------
rem Example: set "BUCHAR_LANGS=buchar;easypascal"
set "BUCHAR_LANGS=buchar"

rem --- Choose source for each language pack’s generated code ------------------
rem Values: Dev (use out/generated/...), Stable (use languages/<lang>/parser)
rem set "BUCHAR_LANG_BUCHAR_SOURCE=Off"
set "BUCHAR_LANG_BUCHAR_SOURCE=Dev"
rem set "BUCHAR_LANG_EASYPASCAL_SOURCE=Stable"

rem --- Extra CMake cache flags convenience (you can append more) -------------
set "BUCHAR_CMAKE_CACHE=-DBUCHAR_LANGS=%BUCHAR_LANGS% -DBUCHAR_LANG_BUCHAR_SOURCE=%BUCHAR_LANG_BUCHAR_SOURCE%"

rem If you consistently use a particular generator, include it here:
if not "%BUCHAR_GENERATOR%"=="" (
  set "BUCHAR_CMAKE_GEN=-G %BUCHAR_GENERATOR%"
) else (
  set "BUCHAR_CMAKE_GEN="
)

rem --- Echo summary -----------------------------------------------------------
echo.
echo ===== Buchar Build Config =====
echo   BUCHAR_ROOT              = %BUCHAR_ROOT%
echo   BUCHAR_PRESET            = %BUCHAR_PRESET%
echo   BUCHAR_CONFIG            = %BUCHAR_CONFIG%
echo   BUCHAR_GENERATOR         = %BUCHAR_GENERATOR%
echo   BUCHAR_BUILD_DIR         = %BUCHAR_BUILD_DIR%
echo   BUCHAR_BIN_DIR           = %BUCHAR_BIN_DIR%
echo   BUCHAR_EXE               = %BUCHAR_EXE%
echo   BUCHAR_OUT_GEN           = %BUCHAR_OUT_GEN%
echo   BUCHAR_LANGS             = %BUCHAR_LANGS%
echo   BUCHAR_LANG_BUCHAR_SOURCE= %BUCHAR_LANG_BUCHAR_SOURCE%
echo   BUCHAR_CMAKE_GEN         = %BUCHAR_CMAKE_GEN%
echo   BUCHAR_CMAKE_CACHE       = %BUCHAR_CMAKE_CACHE%
echo ===============================
echo.

rem --- Helpful next steps (copy/paste) ---------------------------------------
echo To configure:
echo   cmake -S "%BUCHAR_ROOT%" -B "%BUCHAR_BUILD_DIR%" %BUCHAR_CMAKE_GEN% %BUCHAR_CMAKE_CACHE%
echo.
echo To build:
echo   cmake --build "%BUCHAR_BUILD_DIR%" --config %BUCHAR_CONFIG%
echo.
echo To run CLI:
echo   "%BUCHAR_EXE%" --help
echo.

rem NOTE:
rem - Run this script in an existing CMD session so variables remain available.
rem - If you call this from another .bat and want to continue afterwards, use:
rem       call config_buchar_build.bat
rem - To persist across terminals, replace 'set' with 'setx' (system/user-wide),
rem   but be aware setx truncates long values on older Windows and needs a new
rem   terminal to take effect.
