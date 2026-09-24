REM =============================================
REM File: tests\bubas\cases\compile\t46_value_parameter_scalar_independence\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 DEF FN BUMP(VALUE) = VALUE + 100
20 LET ORIGINAL = 5
30 PRINT FN BUMP(ORIGINAL)
40 PRINT ORIGINAL
50 STOP
