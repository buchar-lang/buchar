@echo off
setlocal EnableDelayedExpansion

set "MODE=clang-release-win"
set "LEXEREXEDIR=..\%MODE%"
set "LEXERDIR=..\..\source\demos\lexer"
pushd "%LEXEREXEDIR%"
set "LEXEREXEDIRFULL=%CD%"
popd

pushd "%LEXERDIR%"
set "LEXEREXEDIRRELATIVE=???"

set "files="
set "sep="
for /r %%f in ("demo_lexer_text_*.txt") do (
    echo Testing file: %%~nxf
    set "files=!files!!sep!"%LEXERDIR%\%%~nxf""
    set "sep= "
    "%LEXEREXEDIRFULL%\demo_lexer_text" "%%~nxf"
)
popd
echo.
