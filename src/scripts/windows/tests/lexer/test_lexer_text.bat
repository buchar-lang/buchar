@echo off
setlocal EnableDelayedExpansion

rem set "MODE=clang-debug-win\bin\Debug"
set "MODE=clang-release-win\bin\Release"

set "LEXERDIR=..\..\..\..\..\src\tests\fixtures\lexer\text"
set "BINDIR=..\..\..\..\..\out\build\%MODE%"

echo Current Directory Full Path: %CD%

pushd "%LEXERDIR%"
set "LEXERDIRFULL=%CD%"
popd
echo Lexer Directory Full Path: %LEXERDIRFULL%

pushd "%BINDIR%"
set "BINDIRFULL=%CD%"
popd
echo Bind Directory Full Path: %BINDIRFULL%

pushd "%LEXERDIRFULL%"

set "files="
set "sep="
for /r %%f in ("plain_simple.*.main.txt") do (
    echo Testing file: %%~nxf
    set "files=!files!!sep!"%LEXERDIR%\%%~nxf""
    set "sep= "
    "%BINDIRFULL%\example_lexer_text" "%%~nxf"
)
popd
echo.