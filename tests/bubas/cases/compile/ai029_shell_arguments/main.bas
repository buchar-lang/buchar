REM =============================================
REM File: tests\bubas\cases\compile\ai029_shell_arguments\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 LET P$ = "C:\Windows\System32\cmd.exe"
20 LET C = SHELL(P$, "/c", "echo one two")
30 PRINT C
40 LET D = SHELL(P$, "/c", "echo", "with spaces kept whole")
50 PRINT D
