@echo off
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

setlocal EnableDelayedExpansion

rem Generate all manifest-enabled BUBAS artifacts using `bucle gen`.
set "MODE=llvm-mingw-release-dev-win\bin\Release"
set "LANGUAGE=bubas"
set "GEN_LEXER="
set "GEN_PARSER="
set "VERBOSITY="

pushd "%~dp0" >nul
for %%I in ("%~dp0..\..\..\..") do set "ROOT=%%~fI"
set "BUCLE=%ROOT%\out\build\%MODE%\bucle.exe"
set "MANIFEST=%ROOT%\languages\%LANGUAGE%\manifest.json"

if not exist "%BUCLE%" (
  echo [ERROR] bucle.exe not found: "%BUCLE%"
  popd
  exit /b 1
)
if not exist "%MANIFEST%" (
  echo [ERROR] manifest.json not found: "%MANIFEST%"
  popd
  exit /b 1
)

set "ARGS=gen --language %LANGUAGE%"
if /i "%GEN_LEXER%"=="ON"  set "ARGS=%ARGS% --lexer ON"
if /i "%GEN_LEXER%"=="OFF" set "ARGS=%ARGS% --lexer OFF"
if /i "%GEN_PARSER%"=="ON"  set "ARGS=%ARGS% --parser ON"
if /i "%GEN_PARSER%"=="OFF" set "ARGS=%ARGS% --parser OFF"
if defined VERBOSITY set "ARGS=%ARGS% --verbosity %VERBOSITY%"

pushd "%ROOT%" >nul
"%BUCLE%" %ARGS%
set "EC=%ERRORLEVEL%"
popd >nul
popd
exit /b %EC%
