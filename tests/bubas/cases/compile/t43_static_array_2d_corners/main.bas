REM =============================================
REM File: tests\bubas\cases\compile\t43_static_array_2d_corners\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 DIM MATRIX(2, 3)
20 LET MATRIX(1, 1) = 1
30 LET MATRIX(1, 3) = 3
40 LET MATRIX(2, 1) = 4
50 LET MATRIX(2, 3) = 6
60 PRINT MATRIX(1, 1)
70 PRINT MATRIX(1, 3)
80 PRINT MATRIX(2, 1)
90 PRINT MATRIX(2, 3)
100 STOP
