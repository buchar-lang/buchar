@echo off
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

setlocal

rem set "MODE=llvm-mingw-release-stable-win\bin\Release"
set "MODE=llvm-mingw-release-dev-win\bin\Release"
for %%I in ("%~dp0..\..\..\..\..") do set "ROOT=%%~fI"
set "EXE=%ROOT%\out\build\%MODE%\example_lexer_text.exe"
set "INPUT=%ROOT%\tests\buchar\cases\frontend\smoke\minimal\main.bu"

if not exist "%EXE%" echo [ERROR] executable not found: "%EXE%" & exit /b 1
if not exist "%INPUT%" echo [ERROR] input not found: "%INPUT%" & exit /b 1
"%EXE%" "%INPUT%"
exit /b %ERRORLEVEL%
