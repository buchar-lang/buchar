REM =============================================
REM File: tests\bubas\cases\compile\t41_routine_mutates_global\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 LET COUNTER = 0
20 GOSUB 100
30 PRINT COUNTER
40 GOSUB 100
50 PRINT COUNTER
60 PRINT COUNTER
70 STOP
100 LET COUNTER = COUNTER + 1
110 RETURN
