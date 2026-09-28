REM =============================================
REM File: tests\bubas\cases\compile\t122_shell_absent\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
REM
REM BUCHAR/1-43 - SHELL answers -1 for a child that could not be started. The
REM path names a file that cannot exist, so this is machine-independent; a case
REM that actually starts something lives in
REM tests/runtime/check_language_process.py, which builds its own child.
10 PRINT SHELL("no_such_program_bubas.exe")
20 PRINT SHELL("no_such_program_bubas.exe", "one", "two")
30 LET P$ = "no_such_program_bubas.exe"
40 PRINT SHELL(P$, "arg with spaces")
