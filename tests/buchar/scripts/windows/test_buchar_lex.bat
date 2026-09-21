@echo off
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

setlocal EnableDelayedExpansion

rem set "MODE=llvm-mingw-release-stable-win\bin\Release"
set "MODE=llvm-mingw-release-dev-win\bin\Release"

set "SOURCESDIR=..\..\cases\frontend\smoke\minimal"
set "BINDIR=..\..\..\..\out\build\%MODE%"

pushd "%SOURCESDIR%"
set "SOURCESDIRFULL=%CD%"
popd
echo Sources Directory Full Path: %SOURCESDIRFULL%

pushd "%BINDIR%"
set "BINDIRFULL=%CD%"
popd
echo Bind Directory Full Path: %BINDIRFULL%

pushd "%SOURCESDIRFULL%"
set "files="
set "sep="
for /r %%f in ("*.bu") do (
    echo Testing file: %%~nxf
    set "files=!files!!sep!"%%~nxf""
    set "sep= "    
)

"%BINDIRFULL%\buchar" lex^
    --print-specs^
    !files!

popd

echo.
