@echo off
setlocal EnableDelayedExpansion

rem set "MODE=clang-debug-win\bin\Debug"
set "MODE=clang-release-win\bin\Release"

set "SOURCESDIR=%BUCLE_ROOT%\languages\pascalli\tests\legacy\sources"
set "BINDIR=%BUCLE_ROOT%\out\build\%MODE%"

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
for /r %%f in ("*.pas") do (
    echo Testing file: %%~nxf
    set "files=!files!!sep!"%%~nxf""
    set "sep= "    
)

"%BINDIRFULL%\pascalli" lex^
    --print-specs^
    !files!

popd

echo.
