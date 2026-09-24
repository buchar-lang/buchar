REM =============================================
REM File: tests\bubas\cases\compile\t24_boolean_and_or\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 LET A = 1
20 LET B = 0
30 LET C = 1
40 PRINT A AND B
50 PRINT A AND C
60 PRINT B OR B
70 PRINT B OR C
80 PRINT A AND C AND B
90 PRINT B OR B OR A
100 PRINT (B OR A) AND (C AND B)
110 STOP
