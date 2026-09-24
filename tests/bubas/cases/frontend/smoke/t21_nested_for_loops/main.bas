REM =============================================
REM File: tests\bubas\cases\frontend\smoke\t21_nested_for_loops\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 DIM TABLE(3, 2)
20 FOR I = 1 TO 3
30 FOR J = 1 TO 2
40 LET TABLE(I, J) = (I - 1) * 2 + J - 1
50 NEXT J
60 NEXT I
70 STOP
