@echo off
setlocal EnableDelayedExpansion

rem set "MODE=clang-debug-win\bin\Debug"
set "MODE=clang-release-win\bin\Release"

set "SYNTAXFILE=pascalli.bgsyn"
set "LANGUAGESDIR=%BUCLE_ROOT%\languages"
set "SYNTAXFILEDIR=%BUCLE_ROOT%\languages\pascalli\grammar"
set "INCLUDEDIR=%BUCLE_ROOT%\languages\pascalli\grammar\modules"
set "SOURCESDIR=%BUCLE_ROOT%\languages\pascalli\tests\legacy\sources"
set "BINDIR=%BUCLE_ROOT%\out\build\%MODE%"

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
for /r %%f in ("*.pas") do (
    echo Testing file: %%~nxf
    set "files=!files!!sep!"%%~nxf""
    set "sep= "    
)

"%BINDIRFULL%\bucle" parse^
    --language pascalli^
    --mode dynamic^
    --syntax "%SYNTAXFILEDIRFULL%\%SYNTAXFILE%"^
    --languages-dir "%LANGUAGESDIRFULL%"^
    --include "%INCLUDEDIRFULL%"^
    --print-syntax^
    --print-specs^
    --print-ast^
    --verbosity=2^
    !files!

popd

rem    --print-syntax-code^
rem    --log-lexer-engine^
rem    --log-ast-engine^

echo.
