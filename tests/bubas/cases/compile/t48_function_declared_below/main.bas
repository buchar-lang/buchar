REM =============================================
REM File: tests\bubas\cases\compile\t48_function_declared_below\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 PRINT FN ANSWER()
20 STOP
100 DEF FN ANSWER() = 42
