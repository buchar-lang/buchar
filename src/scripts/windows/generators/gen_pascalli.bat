@echo off
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

echo STARTING pascalli generation...

setlocal EnableDelayedExpansion

rem =============================================================================
rem Generate all manifest-enabled PASCALLI artifacts using `bucle gen`
rem =============================================================================

rem ---- Build config where buchar.exe lives ------------------------------------
rem set "MODE=llvm-mingw-release-stable-win\bin\Release"
set "MODE=llvm-mingw-release-dev-win\bin\Release"

rem ---- Language to generate ---------------------------------------------------
set "LANGUAGE=pascalli"

rem ---- Optional overrides (leave empty to use manifest defaults) --------------
rem Valid values: ON | OFF   (anything else = ignored)
set "GEN_LEXER="
set "GEN_PARSER="

rem Verbosity override (empty = manifest default)
set "VERBOSITY="

rem =============================================================================
rem Resolve paths
rem =============================================================================
pushd "%~dp0" >nul

rem Repo root (this .bat is under src\scripts\windows\generators\… → go 4 levels up)
for %%I in ("%~dp0..\..\..\..") do set "ROOT=%%~fI"

set "BINDIR=%ROOT%\out\build\%MODE%"
set "BUCHAR=%BINDIR%\bucle.exe"
set "MANIFEST=%ROOT%\languages\%LANGUAGE%\manifest.json"

if not exist "%BUCHAR%" (
  echo [ERROR] bucle.exe not found: "%BUCHAR%"
  popd
  exit /b 1
)

if not exist "%MANIFEST%" (
  echo [ERROR] manifest.json not found for language "%LANGUAGE%":
  echo         %MANIFEST%
  popd
  exit /b 1
)

rem =============================================================================
rem Build CLI args (only add non-empty overrides)
rem =============================================================================
set "ARGS=gen --language %LANGUAGE%"

if /i "%GEN_LEXER%"=="ON"  set "ARGS=%ARGS% --lexer ON"
if /i "%GEN_LEXER%"=="OFF" set "ARGS=%ARGS% --lexer OFF"

if /i "%GEN_PARSER%"=="ON"  set "ARGS=%ARGS% --parser ON"
if /i "%GEN_PARSER%"=="OFF" set "ARGS=%ARGS% --parser OFF"

if defined VERBOSITY set "ARGS=%ARGS% --verbosity %VERBOSITY%"
rem =============================================================================
rem Run
rem =============================================================================
echo.
echo === Running: %BUCHAR% %ARGS%
echo     ROOT:     %ROOT%
echo     MANIFEST: %MANIFEST%
echo.

pushd "%ROOT%" >nul
"%BUCHAR%" %ARGS%
set "EC=%ERRORLEVEL%"
popd >nul

if not "%EC%"=="0" (
  echo.
  echo [ERROR] Generation failed with code %EC%.
  popd
  exit /b %EC%
)

echo.
echo SUCCESS.
popd
exit /b 0
