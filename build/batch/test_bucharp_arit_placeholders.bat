@echo off
setlocal EnableDelayedExpansion

set "MODE=clang-release-win"
set "SYNTAXFILE=arit_placeholders"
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

..\%MODE%\bucharp --syntax=%SYNTAXDIR%\%SYNTAXFILE%.syn --print --copy --verbosity=0 %files%