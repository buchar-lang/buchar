@echo off
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

setlocal EnableDelayedExpansion

rem set "MODE=llvm-mingw-release-stable-win\bin\Release"
set "MODE=llvm-mingw-release-dev-win\bin\Release"

set "SYNTAXFILE=buchar.bgsyn"
set "SYNTAXFILEDIR=..\..\..\..\languages\buchar\grammar"
set "INCLUDEDIR=..\..\..\..\languages\buchar\grammar\modules"
set "BINDIR=..\..\..\..\out\build\%MODE%"

pushd "%SYNTAXFILEDIR%"
set "SYNTAXFILEDIRFULL=%CD%"
popd
echo Syntax File Directory Full Path: %SYNTAXFILEDIRFULL%

pushd "%INCLUDEDIR%"
set "INCLUDEDIRFULL=%CD%"
popd
echo Include Directory Full Path: %INCLUDEDIRFULL%

pushd "%BINDIR%"
set "BINDIRFULL=%CD%"
popd
echo Bind Directory Full Path: %BINDIRFULL%

@REM pushd "%SYNTAXFILEDIR%"
@REM set "files="
@REM set "sep="
@REM for /r %%f in ("*.bgsyn") do (
@REM     echo Testing file: %%~nxf
@REM     set "files=!files!!sep!"%LEXERDIR%\%%~nxf""
@REM     set "sep= "
@REM     "%BINDIRFULL%\buchar" lex --lexer syntax "%%~nxf"
@REM )
@REM popd

"%BINDIRFULL%\bucle" lex^
        --mode syntax "%SYNTAXFILEDIRFULL%\%SYNTAXFILE%"^
        --include "%INCLUDEDIRFULL%"^
        --print-specs

echo.
