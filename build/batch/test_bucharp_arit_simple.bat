@echo off
setlocal EnableDelayedExpansion

set "MODE=clang-release-win"
set "SYNTAXFILE=arit_simple"
set "SYNTAXDIR=..\..\syntax\definitions\examples"
set "PROGRAMSDIR=..\..\syntax\tests\examples"
pushd "%PROGRAMSDIR%"

set "files="
set "sep="
for /r %%f in ("code_%SYNTAXFILE%_*.prg") do (
    echo Adding file: %%~nxf
    set "files=!files!!sep!"%PROGRAMSDIR%\%%~nxf""
    set "sep= "
)

popd
echo 

rem ..\%MODE%\bucharp -s %SYNTAXDIR%\%SYNTAXFILE%.syn -p -pc -c -v 0 %files%
..\%MODE%\bucharp -s %SYNTAXDIR%\%SYNTAXFILE%.syn --print=true --copy=true --verbosity=0 %files%