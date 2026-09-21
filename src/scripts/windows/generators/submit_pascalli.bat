@echo off
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

setlocal EnableDelayedExpansion

rem Promote exact indexed PASCALLI artifacts using `bucle submit`.
set "MODE=llvm-mingw-release-dev-win\bin\Release"
set "LANGUAGE=pascalli"
rem Valid values: all | lexer | parser | ast | sem | lowering | cmake | tools | fmt
set "SUBMIT_WHAT=all"
rem Optional: set CLEAN=ON to remove obsolete previous-lock records only.
set "CLEAN="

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

set "ARGS=submit --language %LANGUAGE%"
if /i "%SUBMIT_WHAT%"=="all"      set "ARGS=%ARGS% --what all"
if /i "%SUBMIT_WHAT%"=="lexer"    set "ARGS=%ARGS% --what lexer"
if /i "%SUBMIT_WHAT%"=="parser"   set "ARGS=%ARGS% --what parser"
if /i "%SUBMIT_WHAT%"=="ast"      set "ARGS=%ARGS% --what ast"
if /i "%SUBMIT_WHAT%"=="sem"      set "ARGS=%ARGS% --what sem"
if /i "%SUBMIT_WHAT%"=="lowering" set "ARGS=%ARGS% --what lowering"
if /i "%SUBMIT_WHAT%"=="cmake"    set "ARGS=%ARGS% --what cmake"
if /i "%SUBMIT_WHAT%"=="tools"    set "ARGS=%ARGS% --what tools"
if /i "%SUBMIT_WHAT%"=="fmt"      set "ARGS=%ARGS% --what fmt"
if defined CLEAN set "ARGS=%ARGS% --clean"

pushd "%ROOT%" >nul
"%BUCLE%" %ARGS%
set "EC=%ERRORLEVEL%"
popd >nul
popd
exit /b %EC%
