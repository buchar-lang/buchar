REM =============================================
REM File: tests\bubas\cases\compile\ai007_def_fn_with_parameters\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 DEF FN SQ(X) = X * X
20 DEF FN AVG(A, B) = (A + B) / 2
30 PRINT FN SQ(4)
40 PRINT FN AVG(3, 7)
