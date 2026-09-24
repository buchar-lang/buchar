REM =============================================
REM File: tests\bubas\cases\frontend\errors\t26_array_assignment_missing_value\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 DIM A(3)
20 LET A(1) =
30 PRINT A(1)
