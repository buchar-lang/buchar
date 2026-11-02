REM =============================================
REM File: tests\bubas\fmt\expressions.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 LET P = PI
20 LET A = -(P * 2)
30 LET B = (-P) * 2
40 LET C = A - (B - A)
50 LET D = (2 ^ 3) ^ 2
60 IF NOT (A < B AND B < C) THEN PRINT "no"
70 IF (A < B) = (B < C) THEN PRINT "same"
80 STOP
