REM =============================================
REM File: tests\bubas\cases\frontend\smoke\t11_numeric_array_2d\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 dim a(5)
20 dim b(3, 4)
30 let a(1) = 10
40 let a(2) = 20
50 let a(3) = a(1) + a(2)
60 print a(1)
70 print a(2)
80 print a(3)
90 let b(1, 1) = 100
100 let b(1, 2) = 200
110 let b(2, 3) = 300
120 let b(3, 4) = b(1, 1) + b(2, 3)
130 print b(1, 1)
140 print b(1, 2)
150 print b(2, 3)
160 print b(3, 4)
170 stop
