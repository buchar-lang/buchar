REM =============================================
REM File: tests\bubas\cases\compile\t31_function_return_scalar_values\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 DEF FN GETINT() = 99
20 DEF FN GETREAL() = 2.71
30 DEF FN GETSTRING$() = "ok"
40 LET TEXT$ = FN GETSTRING$()
50 PRINT FN GETINT()
60 PRINT FN GETREAL()
70 PRINT TEXT$
80 STOP
