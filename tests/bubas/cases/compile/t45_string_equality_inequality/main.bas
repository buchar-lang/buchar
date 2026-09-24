REM =============================================
REM File: tests\bubas\cases\compile\t45_string_equality_inequality\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 LET X$ = "hello"
20 LET Y$ = "hello"
30 LET Z$ = "world"
40 IF X$ = Y$ THEN PRINT 1
50 IF X$ <> Z$ THEN PRINT 1
60 STOP
