REM =============================================
REM File: tests\bubas\cases\compile\t120_array_rank_leak\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 DIM A(2, 2)
20 LET A(1) = 5
30 PRINT A(1)
