REM =============================================
REM File: tests\bubas\cases\frontend\smoke\t15_string_array_slice\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 dim fruits$(3)
20 let fruits$(1) = "apple"
30 let fruits$(2) = "banana"
40 let fruits$(3) = "cherry"
50 print fruits$(1)
60 print fruits$(2)
70 print fruits$(3)
80 let elem$ = fruits$(1)
90 print elem$(1 to 3)
100 let elem$ = fruits$(2)
110 print elem$(1 to 3)
120 print elem$(4 to 6)
130 let elem$ = fruits$(3)
140 print elem$(to 4)
150 print elem$(4 to)
160 stop
