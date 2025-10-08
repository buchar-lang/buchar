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
set "GRAMMARFILE1=arithmetics_simple.syn"
set "GRAMMARFILE2=arithmetics_test.syn"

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

if not exist "%BINDIRFULL%\buchar.exe" (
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
set "GRAMARG=--grammar "%GRAMMARDIRFULL%\%GRAMMARFILE1%""
set "GRAMARG2=--grammar "%GRAMMARDIRFULL%\%GRAMMARFILE2%""
set "GEN="%BINDIRFULL%\buchar" gen lexer"

rem Outputs
set "OUT_CPP1=%OUTDIRFULL%\lexspec_basic.cpp"
set "OUT_CPP2=%OUTDIRFULL%\lexspec_with_hpp.cpp"
set "OUT_HPP2=%OUTDIRFULL%\lexspec_with_hpp.hpp"
set "OUT_CPP3=%OUTDIRFULL%\lexspec_ini.cpp"
set "OUT_INI3=%OUTDIRFULL%\lexspec.ini"
set "OUT_CPP4=%OUTDIRFULL%\lexspec_stdout.cpp"
set "OUT_CPP5=%OUTDIRFULL%\lexspec_positional.cpp"

rem Counters
set /a PASS=0
set /a FAIL=0

rem -----------------------------------------------------------------------------
rem Test 1: Basic generation (cpp only, defaults)
rem -----------------------------------------------------------------------------
echo [1] Basic cpp-only (defaults)
%GEN% %GRAMARG% %INCFLAGS% --out-cpp "%OUT_CPP1%"
if errorlevel 1 (echo   FAIL ^(rc=%ERRORLEVEL%^) & set /a FAIL+=1) else (echo   PASS & set /a PASS+=1)
echo.

rem -----------------------------------------------------------------------------
rem Test 2: With header + custom ns/func/guard/prefix/ids/ident-case/banner
rem -----------------------------------------------------------------------------
echo [2] C++ + header; custom ns/func/guard/prefix/ids/ident-case/banner
%GEN% %GRAMARG% %INCFLAGS% ^
  --out-cpp "%OUT_CPP2%" ^
  --out-hpp "%OUT_HPP2%" ^
  --ns "buchar::cppgen::lexspec" ^
  --func "makeCodeLexerSpec" ^
  --header-guard "BUCHAR_CPPGEN_LEXSPEC_HPP" ^
  --enum-prefix "TOK_" ^
  --ids-base 2000 ^
  --ident-case 0 ^
  --emit-banner 0
if errorlevel 1 (echo   FAIL ^(rc=%ERRORLEVEL%^) & set /a FAIL+=1) else (echo   PASS & set /a PASS+=1)
echo.

rem -----------------------------------------------------------------------------
rem Test 3: Export INI alongside cpp
rem -----------------------------------------------------------------------------
echo [3] Export INI snapshot
%GEN% %GRAMARG% %INCFLAGS% ^
  --enum-prefix "CODE_TOKEN_" ^
  --ids-base 6020 ^
  --out-cpp "%OUT_CPP3%" ^
  --export-ini "%OUT_INI3%"
if errorlevel 1 (echo   FAIL ^(rc=%ERRORLEVEL%^) & set /a FAIL+=1) else (echo   PASS & set /a PASS+=1)
echo.

rem -----------------------------------------------------------------------------
rem Test 4: --stdout (redirect to file), also exercise --enum-prefix again
rem -----------------------------------------------------------------------------
echo [4] Stdout mode ^(redirect to file^) with custom enum prefix
%GEN% %GRAMARG% %INCFLAGS% --enum-prefix "TK_" --stdout > "%OUT_CPP4%"
if errorlevel 1 (echo   FAIL ^(rc=%ERRORLEVEL%^) & set /a FAIL+=1) else (echo   PASS & set /a PASS+=1)
echo.

rem -----------------------------------------------------------------------------
rem Test 5: Validate-only (+ fail-on-warnings; expected to pass normally)
rem -----------------------------------------------------------------------------
echo [5] Validate-only (+ fail-on-warnings)
%GEN% %GRAMARG2% %INCFLAGS% --validate-only --fail-on-warnings --print 
if errorlevel 1 (echo   FAIL ^(rc=%ERRORLEVEL%^) & set /a FAIL+=1) else (echo   PASS & set /a PASS+=1)
echo.

rem -----------------------------------------------------------------------------
rem Test 6: Positional grammar (no --grammar flag), write cpp
rem -----------------------------------------------------------------------------
echo [6] Positional grammar argument (cxxopts v3 unmatched) 
%GEN% "%GRAMMARDIRFULL%\%GRAMMARFILE1%" %INCFLAGS% --out-cpp "%OUT_CPP5%"
if errorlevel 1 (echo   FAIL ^(rc=%ERRORLEVEL%^) & set /a FAIL+=1) else (echo   PASS & set /a PASS+=1)
echo.

:end
rem -----------------------------------------------------------------------------
rem Summary
rem -----------------------------------------------------------------------------
echo Tests finished. PASS=%PASS% FAIL=%FAIL%
if %FAIL% NEQ 0 (exit /b 1) else (exit /b 0)
