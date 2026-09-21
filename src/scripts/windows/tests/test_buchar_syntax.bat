@echo off
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

setlocal

rem set "MODE=llvm-mingw-release-stable-win\bin\Release"
set "MODE=llvm-mingw-release-dev-win\bin\Release"
for %%I in ("%~dp0..\..\..\..") do set "ROOT=%%~fI"
set "BUCLE=%ROOT%\out\build\%MODE%\bucle.exe"
set "SYNTAX=%ROOT%\languages\buchar\grammar\buchar.bgsyn"

if not exist "%BUCLE%" echo [ERROR] bucle.exe not found: "%BUCLE%" & exit /b 1
"%BUCLE%" lex --mode syntax "%SYNTAX%" --include "%ROOT%\languages\buchar\grammar\modules" --print-specs
exit /b %ERRORLEVEL%
