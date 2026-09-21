REM =============================================
REM File: tests\bubas\cases\frontend\smoke\t08_def_fn\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 def fn sq(x) = x * x
20 def fn avg(a, b) = (a + b) / 2
30 def fn cube() = 27
40 print fn sq(4)
50 print fn avg(3, 7)
60 print fn cube()
70 stop
