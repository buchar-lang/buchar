@echo off
setlocal EnableDelayedExpansion

rem -----------------------------------------------------------------------------
rem User-configurable paths
rem -----------------------------------------------------------------------------
rem Build config (as in your existing scripts)
rem set "MODE=clang-debug-win\bin\Debug"
set "MODE=clang-release-win\bin\Release"

rem Folder with your grammar(s)
set "GRAMMARDIR=..\..\..\..\src\tests\fixtures\grammar"

rem Main grammar file (edit this to the file you want to test)
set "GRAMMARMASK=*"

rem Optional include dirs for #include in grammar (repeat as needed)
rem leave empty to skip
set "INCLUDE1=..\..\..\..\src\tests\fixtures\syntax\includes"
set "INCLUDE2="

rem Output directory for generated artifacts (cpp/hpp/ini)
set "OUTDIR=..\..\..\..\out\tests\buchar_gen_lexer"

rem Where the built buchar binary lives
set "BINDIR=..\..\..\..\out\build\%MODE%"

rem -----------------------------------------------------------------------------
rem Resolve full paths and prep environment
rem -----------------------------------------------------------------------------
pushd "%GRAMMARDIR%"
set "GRAMMARDIRFULL=%CD%"
popd
echo Grammar Directory Full Path: %GRAMMARDIRFULL%

if not exist "%GRAMMARDIRFULL%\%GRAMMARFILE1%" (
  echo ERROR: Grammar file not found: "%GRAMMARDIRFULL%\%GRAMMARFILE1%"
  exit /b 1
)

pushd "%BINDIR%"
set "BINDIRFULL=%CD%"
popd
echo Bin Directory Full Path: %BINDIRFULL%

if not exist "%BINDIRFULL%\buchardk.exe" (
  echo ERROR: buchar.exe not found in "%BINDIRFULL%"
  exit /b 1
)

pushd "%OUTDIR%" 2>nul
if errorlevel 1 (
  echo Creating output directory: "%OUTDIR%"
  mkdir "%OUTDIR%" || (echo ERROR: Failed to create "%OUTDIR%" & exit /b 1)
  pushd "%OUTDIR%"
)
set "OUTDIRFULL=%CD%"
popd
echo Output Directory Full Path: %OUTDIRFULL%
echo.

rem Build -I flags (only include non-empty variables)
set "INCFLAGS="
if defined INCLUDE1 set INCFLAGS=%INCFLAGS% -I "%INCLUDE1%"
if defined INCLUDE2 set INCFLAGS=%INCFLAGS% -I "%INCLUDE2%"

rem Common argument pieces
set "GEN="%BINDIRFULL%\buchar" gen lexer"

rem Outputs

rem Counters
set /a PASS=0
set /a FAIL=0

pushd "%GRAMMARDIRFULL%"

for /r %%f in ("*.syn") do (
    echo Testing file: %%~nxf
    set "GRAMARG=--grammar "%%~nxf""
    REM echo ***-!GRAMARG!-***
    %GEN% !GRAMARG! %INCFLAGS% --validate-only --fail-on-warnings --print
    echo.
)
popd

