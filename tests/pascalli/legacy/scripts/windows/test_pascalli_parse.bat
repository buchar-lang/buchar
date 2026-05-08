@echo off
setlocal EnableDelayedExpansion

rem set "MODE=clang-debug-win\bin\Debug"
set "MODE=clang-release-win\bin\Release"

set "INCLUDEDIR=%BUCLE_ROOT%\languages\buchar\grammar\modules"
set "SOURCESDIR=%BUCLE_ROOT%\languages\buchar\tests\legacy\sources"
set "BINDIR=%BUCLE_ROOT%\out\build\%MODE%"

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

pushd "%SOURCESDIRFULL%"
set "files="
set "sep="
for /r %%f in ("*.pas") do (
    echo Testing file: %%~nxf
    set "files=!files!!sep!"%%~nxf""
    set "sep= "    
)

"%BINDIRFULL%\pascalli" parse^
    --print-specs^
    !files!

popd

echo.
