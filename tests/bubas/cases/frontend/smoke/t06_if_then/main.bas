REM =============================================
REM File: tests\bubas\cases\frontend\smoke\t06_if_then\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 let x = 5
20 if x > 3 then print x
30 if x = 5 then print "five": print "yes"
40 if x > 0 and x < 10 then print "in range"
50 if not x > 10 then print "not big"
60 stop
