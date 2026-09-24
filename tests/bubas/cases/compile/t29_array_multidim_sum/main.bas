REM =============================================
REM File: tests\bubas\cases\compile\t29_array_multidim_sum\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 DIM MATRIX(3, 4)
20 LET MATRIX(1, 1) = 10
30 LET MATRIX(1, 2) = 20
40 LET MATRIX(2, 1) = 30
50 LET MATRIX(2, 2) = 40
60 LET TOTAL = MATRIX(1, 1) + MATRIX(1, 2) + MATRIX(2, 1) + MATRIX(2, 2)
70 PRINT TOTAL
80 STOP
