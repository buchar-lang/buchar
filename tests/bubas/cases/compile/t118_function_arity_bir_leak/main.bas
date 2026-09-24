REM =============================================
REM File: tests\bubas\cases\compile\t118_function_arity_bir_leak\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 DEF fn F(X) = X
20 LET A = fn F(1, 2)
30 PRINT A
