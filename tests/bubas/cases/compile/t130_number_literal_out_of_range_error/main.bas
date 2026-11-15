REM =============================================
REM File: tests\bubas\cases\compile\t130_number_literal_out_of_range_error\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

REM BUCHAR/1-97: a literal past the largest double is refused at the
REM literal, once, never as a syntax error.
10 LET X = 2
20 PRINT X * 1.0E400
