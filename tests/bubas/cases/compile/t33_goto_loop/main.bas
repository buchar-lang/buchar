REM =============================================
REM File: tests\bubas\cases\compile\t33_goto_loop\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 LET N = 3
20 IF N > 0 THEN PRINT N: LET N = N - 1: GOTO 20
30 STOP
