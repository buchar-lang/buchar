REM =============================================
REM File: tests\bubas\cases\compile\t123_unary_minus_signed_zero\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
REM
REM BUCLE/LOWER-3 - unary minus is IEEE negation, so -X of 0 is -0 and agrees
REM with -1 * X; 1 / -X shows the sign.
10 LET P = 0
20 LET N = -P
30 LET B = 2.5
40 LET F = 1 / P
50 PRINT -P, 1 / -P, -1 * P, 1 / (-1 * P)
60 PRINT -N, 1 / -N
70 PRINT -B, 1 / -B
80 PRINT -F, 1 / -F
