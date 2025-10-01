@echo off
setlocal EnableDelayedExpansion

rem -----------------------------------------------------------------------------
rem User-configurable paths
rem -----------------------------------------------------------------------------
rem Build config (as in your existing scripts)
rem set "MODE=clang-debug-win\bin\Debug"
set "MODE=clang-release-win\bin\Release"

rem Folder with your grammar(s)
set "GRAMMARDIR=..\..\..\src\tests\fixtures\grammar"

rem Grammar files to exercise
set "GRAMMARFILE1=arithmetics_simple.syn"
set "GRAMMARFILE2=arithmetics_test.syn"

rem Optional include dirs for #include in grammar (repeat as needed)
set "INCLUDE1=..\..\..\src\tests\fixtures\syntax\includes"
set "INCLUDE2="

rem Output directory for generated artifacts
set "OUTDIR=..\..\..\out\generated\parser\tests"

rem Where the built buchar binary lives
set "BINDIR=..\..\..\out\build\%MODE%"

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
if not exist "%GRAMMARDIRFULL%\%GRAMMARFILE2%" (
  echo ERROR: Grammar file not found: "%GRAMMARDIRFULL%\%GRAMMARFILE2%"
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
set "GEN="%BINDIRFULL%\buchar" gen parser"

rem Outputs
set "OUT_PARSER_HPP1=%OUTDIRFULL%\ArithmeticsSimpleParser.hpp"
set "OUT_PARSER_CPP1=%OUTDIRFULL%\ArithmeticsSimpleParser.cpp"
set "OUT_TOKENS_HPP1=%OUTDIRFULL%\arithmetics_simple_tokens.hpp"

set "OUT_PARSER_HPP2=%OUTDIRFULL%\ArithmeticsSimple2Parser.hpp"
set "OUT_PARSER_CPP2=%OUTDIRFULL%\ArithmeticsSimple2Parser.cpp"
rem Intentionally skip tokens header in test 2

set "OUT_PARSER_HPP3=%OUTDIRFULL%\ArithmeticsTestParser.hpp"
set "OUT_PARSER_CPP3=%OUTDIRFULL%\ArithmeticsTestParser.cpp"
set "OUT_TOKENS_HPP3=%OUTDIRFULL%\arithmetics_test_tokens.hpp"

set "OUT_PARSER_HPP4=%OUTDIRFULL%\PositionalParser.hpp"
set "OUT_PARSER_CPP4=%OUTDIRFULL%\PositionalParser.cpp"
set "OUT_TOKENS_HPP4=%OUTDIRFULL%\positional_tokens.hpp"

set "OUT_PARSER_HPP5=%OUTDIRFULL%\NoTokensHeaderParser.hpp"
set "OUT_PARSER_CPP5=%OUTDIRFULL%\NoTokensHeaderParser.cpp"
rem Intentionally empty tokens header path in test 5

rem Counters
set /a PASS=0
set /a FAIL=0

rem -----------------------------------------------------------------------------
rem Test 1: Basic generation (explicit outputs, tokens header emitted)
rem -----------------------------------------------------------------------------
echo [1] Basic parser scaffold (cpp+hpp+tokens; deterministic)
%GEN% %GRAMARG% %INCFLAGS% ^
  --class "ArithmeticsSimpleParser" ^
  --ns "buchar::generated" ^
  --out-parser-hpp "%OUT_PARSER_HPP1%" ^
  --out-parser-cpp "%OUT_PARSER_CPP1%" ^
  --out-tokens-hpp "%OUT_TOKENS_HPP1%" ^
  --token-prefix "TOK_" ^
  --deterministic 1
if errorlevel 1 (echo   FAIL ^(rc=%ERRORLEVEL%^) & set /a FAIL+=1) else (echo   PASS & set /a PASS+=1)
echo.

rem -----------------------------------------------------------------------------
rem Test 2: Skip tokens header (explicit empty), custom class name
rem -----------------------------------------------------------------------------
echo [2] Parser scaffold without tokens header
%GEN% %GRAMARG% %INCFLAGS% ^
  --class "ArithmeticsSimple2Parser" ^
  --ns "buchar::generated" ^
  --out-parser-hpp "%OUT_PARSER_HPP2%" ^
  --out-parser-cpp "%OUT_PARSER_CPP2%" ^
  --out-tokens-hpp "" ^
  --token-prefix "CP_TOK_" ^
  --deterministic 1
if errorlevel 1 (echo   FAIL ^(rc=%ERRORLEVEL%^) & set /a FAIL+=1) else (echo   PASS & set /a PASS+=1)
echo.

rem -----------------------------------------------------------------------------
rem Test 3: Second grammar, custom ns, nondeterministic order, print rules+code
rem -----------------------------------------------------------------------------
echo [3] Second grammar; custom ns; nondeterministic; print rules+code
%GEN% %GRAMARG2% %INCFLAGS% ^
  --class "ArithmeticsTestParser" ^
  --ns "buchar::generated" ^
  --out-parser-hpp "%OUT_PARSER_HPP3%" ^
  --out-parser-cpp "%OUT_PARSER_CPP3%" ^
  --out-tokens-hpp "%OUT_TOKENS_HPP3%" ^
  --token-prefix "TOK_" ^
  --deterministic 0 ^
  --print --printcode --verbosity 1
if errorlevel 1 (echo   FAIL ^(rc=%ERRORLEVEL%^) & set /a FAIL+=1) else (echo   PASS & set /a PASS+=1)
echo.

rem -----------------------------------------------------------------------------
rem Test 4: Positional grammar argument (no --grammar flag)
rem -----------------------------------------------------------------------------
echo [4] Positional grammar argument (no --grammar)
%GEN% "%GRAMMARDIRFULL%\%GRAMMARFILE1%" %INCFLAGS% ^
  --class "PositionalParser" ^
  --ns "buchar::generated" ^
  --out-parser-hpp "%OUT_PARSER_HPP4%" ^
  --out-parser-cpp "%OUT_PARSER_CPP4%" ^
  --out-tokens-hpp "%OUT_TOKENS_HPP4%" ^
  --token-prefix "TOK_"
if errorlevel 1 (echo   FAIL ^(rc=%ERRORLEVEL%^) & set /a FAIL+=1) else (echo   PASS & set /a PASS+=1)
echo.

rem -----------------------------------------------------------------------------
rem Test 5: Explicitly skip tokens header via empty flag; deterministic off
rem -----------------------------------------------------------------------------
echo [5] No tokens header (explicit empty), deterministic=0
%GEN% %GRAMARG% %INCFLAGS% ^
  --class "NoTokensHeaderParser" ^
  --ns "buchar::generated" ^
  --out-parser-hpp "%OUT_PARSER_HPP5%" ^
  --out-parser-cpp "%OUT_PARSER_CPP5%" ^
  --out-tokens-hpp "" ^
  --token-prefix "TOK_" ^
  --deterministic 0
if errorlevel 1 (echo   FAIL ^(rc=%ERRORLEVEL%^) & set /a FAIL+=1) else (echo   PASS & set /a PASS+=1)
echo.

:end
rem -----------------------------------------------------------------------------
rem Summary
rem -----------------------------------------------------------------------------
echo Tests finished. PASS=%PASS% FAIL=%FAIL%
if %FAIL% NEQ 0 (exit /b 1) else (exit /b 0)
