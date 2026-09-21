REM =============================================
REM File: tests\bubas\cases\compile\t20_nan_comparison\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 let z = 0
20 let n = z / z
30 print n <> n
40 print n = n
50 print 1 <> 2
60 print 2 <> 2
70 print n < 1
80 print n >= 1
90 stop
