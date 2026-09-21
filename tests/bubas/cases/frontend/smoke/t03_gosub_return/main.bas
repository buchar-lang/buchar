REM =============================================
REM File: tests\bubas\cases\frontend\smoke\t03_gosub_return\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 gosub 100
20 gosub 100
30 stop
100 print "in sub"
110 return
