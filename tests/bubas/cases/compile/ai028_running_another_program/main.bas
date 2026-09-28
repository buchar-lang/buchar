REM =============================================
REM File: tests\bubas\cases\compile\ai028_running_another_program\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 LET C = SHELL("C:\Windows\System32\cmd.exe", "/c", "echo hello")
20 PRINT C
30 LET D = SHELL("no_such_program.exe")
40 PRINT D
