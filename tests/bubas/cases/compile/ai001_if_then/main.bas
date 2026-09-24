REM =============================================
REM File: tests\bubas\cases\compile\ai001_if_then\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 LET X = 5
20 IF X > 3 THEN PRINT X
30 IF X = 5 THEN PRINT "five": PRINT "yes"
40 IF NOT X > 10 THEN PRINT "not big"
