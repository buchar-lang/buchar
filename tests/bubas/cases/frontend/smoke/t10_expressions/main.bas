REM =============================================
REM File: tests\bubas\cases\frontend\smoke\t10_expressions\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 let a = 2 + 3 * 4
20 let b = (2 + 3) * 4
30 let c = 2 ^ 3
40 let d = SQR 16
50 let e = ABS -5
60 if a > 10 and b = 20 then print "ok"
70 if not a < 5 then print "not small"
80 if a > 0 or b > 0 then print "positive"
90 print a
100 stop
