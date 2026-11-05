REM =============================================
REM File: tests\bubas\cases\compile\t126_array_second_axis_past_dim_runtime_error\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

REM PASCALLI/ARRAY-BOUNDS: each axis is checked against its own extent. M(1, 5)
REM lands inside the twelve-element buffer and is still out of range.
10 DIM M(3, 4)
20 LET J = 5
30 PRINT M(1, J)
