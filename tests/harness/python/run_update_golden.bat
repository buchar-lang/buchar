@echo off
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

rem The harness discovers bucle.exe from the release presets; set BUCLE to override.
echo For complete reset of golden files, run: python "%~dp0update_golden.py" --force
echo python "%~dp0update_golden.py" %*
python "%~dp0update_golden.py" %*
