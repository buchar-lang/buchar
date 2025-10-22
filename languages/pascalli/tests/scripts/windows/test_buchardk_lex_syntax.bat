@echo off
setlocal EnableDelayedExpansion

rem set "MODE=clang-debug-win\bin\Debug"
set "MODE=clang-release-win\bin\Release"

set "SYNTAXFILE=pascalli.bgsyn"
set "SYNTAXFILEDIR=..\..\..\..\..\languages\pascalli\grammar"
set "INCLUDEDIR=..\..\..\..\..\languages\pascalli\grammar\modules"
set "BINDIR=..\..\..\..\..\out\build\%MODE%"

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

"%BINDIRFULL%\buchardk" lex^
        --mode syntax "%SYNTAXFILEDIRFULL%\%SYNTAXFILE%"^
        --include "%INCLUDEDIRFULL%"^
        --print-specs

echo.
