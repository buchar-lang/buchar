@echo off
setlocal

rem set "MODE=llvm-mingw-release-stable-win\bin\Release"
set "MODE=llvm-mingw-release-dev-win\bin\Release"
for %%I in ("%~dp0..\..\..\..") do set "ROOT=%%~fI"
set "BUCLE=%ROOT%\out\build\%MODE%\bucle.exe"

if not exist "%BUCLE%" echo [ERROR] bucle.exe not found: "%BUCLE%" & exit /b 1
pushd "%ROOT%" >nul
"%BUCLE%" gen --language buchar --ast OFF --sem OFF --lower OFF --lexer ON --parser OFF --init OFF --tools OFF --fmt OFF
set "EC=%ERRORLEVEL%"
popd >nul
exit /b %EC%
