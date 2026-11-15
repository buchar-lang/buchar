REM =============================================
REM File: tests\bubas\cases\compile\t129_number_literal_subnormal\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

REM BUCHAR/1-97: a literal below the normal range is its value, and one
REM below the smallest subnormal rounds to zero.
10 LET T = 1.0E-310
20 PRINT T * 1.0E10
30 PRINT 1E-400
