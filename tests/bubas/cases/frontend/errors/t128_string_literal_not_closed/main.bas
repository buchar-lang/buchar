REM =============================================
REM File: tests\bubas\cases\frontend\errors\t128_string_literal_not_closed\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

REM BUCHAR/1-94: a string ends on its line; one left open is refused at its
REM opener rather than at the next quote below.

10 LET S$ = "oops
20 LET T$ = "fine"
30 PRINT S$
