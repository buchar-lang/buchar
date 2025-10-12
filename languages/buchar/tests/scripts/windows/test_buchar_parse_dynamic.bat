@echo off
setlocal EnableDelayedExpansion

rem set "MODE=clang-debug-win\bin\Debug"
set "MODE=clang-release-win\bin\Release"

\scripts\windows
\sources

set "SYNTAXFILE=buchar.syn"
set "LANGUAGESDIR=..\..\..\..\..\languages"
set "SYNTAXFILEDIR=..\..\..\..\..\languages\buchar\grammar"
set "INCLUDEDIR=..\..\..\..\..\languages\buchar\grammar\modules"
set "SOURCESDIR=..\..\sources"
set "BINDIR=..\..\..\..\..\out\build\%MODE%"

pushd "%SYNTAXFILEDIR%"
set "SYNTAXFILEDIRFULL=%CD%"
popd
echo Syntax File Directory Full Path: %SYNTAXFILEDIRFULL%

pushd "%INCLUDEDIR%"
set "INCLUDEDIRFULL=%CD%"
popd
echo Include Directory Full Path: %INCLUDEDIRFULL%

pushd "%SOURCESDIR%"
set "SOURCESDIRFULL=%CD%"
popd
echo Sources Directory Full Path: %SOURCESDIRFULL%

pushd "%BINDIR%"
set "BINDIRFULL=%CD%"
popd
echo Bind Directory Full Path: %BINDIRFULL%

pushd "%LANGUAGESDIR%"
set "LANGUAGESDIRFULL=%CD%"
popd
echo Languages Directory Full Path: %LANGUAGESDIRFULL%

pushd "%SOURCESDIRFULL%"
set "files="
set "sep="
for /r %%f in ("*.buchar") do (
    echo Testing file: %%~nxf
    set "files=!files!!sep!"%%~nxf""
    set "sep= "    
)

"%BINDIRFULL%\buchar" parse^
    --language buchar^
    --mode dynamic^
    --syntax "%SYNTAXFILEDIRFULL%\%SYNTAXFILE%"^
    --languages-dir "%LANGUAGESDIRFULL%"^
    --include "%INCLUDEDIRFULL%"^
    --print-syntax^
    --print-specs^
    --print-ast^
    !files!

popd

rem    --print-syntax-code^

echo.
