REM =============================================
REM File: tests\bubas\cases\compile\t42_routine_reads_global\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 LET BASE = 3
20 LET ANSWER = 99
30 GOSUB 100
40 PRINT BASE
50 STOP
100 PRINT ANSWER
110 RETURN
