@echo off
setlocal EnableDelayedExpansion

rem set "MODE=clang-debug-win\bin\Debug"
set "MODE=clang-release-win\bin\Release"

set "SYNTAXFILE=arithmetics_placeholders"

set "SYNTAXDIR=..\..\..\tests\fixtures\grammar"
set "PROGRAMSDIR=..\..\..\tests\fixtures\parser"
set "BINDIR=..\..\..\..\out\build\%MODE%"

pushd "%SYNTAXDIR%"
set "SYNTAXDIRFULL=%CD%"
popd
echo Syntax Directory Full Path: %SYNTAXDIRFULL%

pushd "%PROGRAMSDIR%"
set "PROGRAMSDIRFULL=%CD%"
popd
echo Programs Directory Full Path: %PROGRAMSDIRFULL%

pushd "%BINDIR%"
set "BINDIRFULL=%CD%"
popd
echo Bind Directory Full Path: %BINDIRFULL%

pushd %PROGRAMSDIRFULL%

set "files="
set "sep="
for /r %%f in ("%SYNTAXFILE%_*.*.prg") do (
    echo Adding file: %%~nxf
    set "files=!files!!sep!"%PROGRAMSDIR%\%%~nxf""
    set "sep= "
)
echo Files to process: %files%

popd

echo %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
echo %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
echo Running Buchar parse command DYNAMIC
echo %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
echo %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%BINDIRFULL%\buchar parse --language buchar --mode dynamic --syntax %SYNTAXDIRFULL%\%SYNTAXFILE%.syn --copy --print-syntax %files%

echo %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
echo %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
echo Running Buchar parse command HARDCODED
echo %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
echo %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%BINDIRFULL%\buchar parse --language buchar --mode hardcoded --copy --print-syntax %files%