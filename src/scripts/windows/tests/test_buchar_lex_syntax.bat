@echo off
setlocal EnableDelayedExpansion

rem set "MODE=clang-debug-win\bin\Debug"
set "MODE=clang-release-win\bin\Release"

set "LEXERDIR=..\..\..\..\src\tests\fixtures\lexer\syntax"
set "BINDIR=..\..\..\..\out\build\%MODE%"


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
for /r %%f in ("*.syn") do (
    echo Testing file: %%~nxf
    set "files=!files!!sep!"%LEXERDIR%\%%~nxf""
    set "sep= "
    "%BINDIRFULL%\buchar" lex --lexer syntax "%%~nxf"
)
popd
echo.
