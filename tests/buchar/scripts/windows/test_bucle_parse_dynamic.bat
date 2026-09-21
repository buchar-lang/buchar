@echo off
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

setlocal EnableDelayedExpansion

rem set "MODE=llvm-mingw-release-stable-win\bin\Release"
set "MODE=llvm-mingw-release-dev-win\bin\Release"

set "SYNTAXFILE=buchar.bgsyn"
set "LANGUAGESDIR=..\..\..\..\languages"
set "SYNTAXFILEDIR=..\..\..\..\languages\buchar\grammar"
set "INCLUDEDIR=..\..\..\..\languages\buchar\grammar\modules"
set "SOURCESDIR=..\..\cases\frontend\smoke\minimal"
set "BINDIR=..\..\..\..\out\build\%MODE%"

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
for /r %%f in ("*.bu") do (
    echo Testing file: %%~nxf
    set "files=!files!!sep!"%%~nxf""
    set "sep= "    
)

"%BINDIRFULL%\bucle" parse^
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
