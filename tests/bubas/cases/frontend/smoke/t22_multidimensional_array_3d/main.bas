REM =============================================
REM File: tests\bubas\cases\frontend\smoke\t22_multidimensional_array_3d\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 DIM CUBE(2, 3, 4)
20 LET CUBE(1, 1, 1) = 1
30 LET CUBE(2, 3, 4) = 24
40 PRINT CUBE(2, 3, 4)
50 STOP
