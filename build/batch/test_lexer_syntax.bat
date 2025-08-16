@echo off
setlocal EnableDelayedExpansion

set "MODE=clang-release-win"
set "LEXEREXEDIR=..\%MODE%"
set "LEXERDIR=..\..\syntax\definitions\examples"
pushd "%LEXEREXEDIR%"
set "LEXEREXEDIRFULL=%CD%"
popd

pushd "%LEXERDIR%"

set "files="
set "sep="
for /r %%f in ("*.syn") do (
    echo Testing file: %%~nxf
    set "files=!files!!sep!"%LEXERDIR%\%%~nxf""
    set "sep= "
    "%LEXEREXEDIRFULL%\demo_lexer_syntax" "%%~nxf"
)
popd
echo.
