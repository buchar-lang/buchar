@echo off
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

rem The harness discovers bucle.exe from the release presets; set BUCLE to override.
echo python "%~dp0run.py" %*
python "%~dp0run.py" %*
