REM =============================================
REM File: tests\bubas\cases\compile\t125_array_index_past_dim_runtime_error\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

REM PASCALLI/ARRAY-BOUNDS: an index past a DIM extent traps. It used to read and
REM write past the array.
10 DIM A(5)
20 LET A(5) = 50
30 PRINT A(5)
40 LET I = 9
50 LET A(I) = 10
60 PRINT "unreachable"
