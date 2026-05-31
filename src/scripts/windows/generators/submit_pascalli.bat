@echo off
setlocal EnableDelayedExpansion

rem =============================================================================
rem Generate Buchar (lexer + parser) using manifest-driven `buchar gen`
rem =============================================================================

rem ---- Build config where buchar.exe lives ------------------------------------
rem set "MODE=clang-debug-win\bin\Debug"
set "MODE=clang-release-win\bin\Release"

rem ---- Language to generate ---------------------------------------------------
set "LANGUAGE=pascalli"

rem ---- Optional overrides (leave empty to use manifest defaults) --------------
rem Valid values: lowering | sem | ast | lexer | parser | cmake | all
rem Default: lowering — the safe narrow artifact. Override explicitly for broader ops.
set "SUBMIT_WHAT=lowering"

rem Backup override — default OFF (backup via git; --backup triggers MAX_PATH issues on Windows)
set "BACKUP="

rem Clean override — default OFF; --clean --what all is explicitly forbidden
set "CLEAN="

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
set "ARGS=submit --language %LANGUAGE%"

if /i "%SUBMIT_WHAT%"=="all"      set "ARGS=%ARGS% --what all"
if /i "%SUBMIT_WHAT%"=="lowering" set "ARGS=%ARGS% --what lowering"
if /i "%SUBMIT_WHAT%"=="sem"      set "ARGS=%ARGS% --what sem"
if /i "%SUBMIT_WHAT%"=="ast"      set "ARGS=%ARGS% --what ast"
if /i "%SUBMIT_WHAT%"=="lexer"    set "ARGS=%ARGS% --what lexer"
if /i "%SUBMIT_WHAT%"=="parser"   set "ARGS=%ARGS% --what parser"
if /i "%SUBMIT_WHAT%"=="cmake"    set "ARGS=%ARGS% --what cmake"
if /i "%SUBMIT_WHAT%"=="tools"    set "ARGS=%ARGS% --what tools"
if /i "%SUBMIT_WHAT%"=="fmt"      set "ARGS=%ARGS% --what fmt"

if defined BACKUP set "ARGS=%ARGS% --backup"
if defined CLEAN  set "ARGS=%ARGS% --clean"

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
