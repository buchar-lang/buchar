REM =============================================
REM File: tests\bubas\cases\frontend\smoke\t13_string_array\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 dim words$(3)
20 dim grid$(2, 2)
30 let words$(1) = "alpha"
40 let words$(2) = "beta"
50 let words$(3) = "gamma"
60 print words$(1)
70 print words$(2)
80 print words$(3)
90 let grid$(1, 1) = "aa"
100 let grid$(1, 2) = "bb"
110 let grid$(2, 1) = "cc"
120 let grid$(2, 2) = "dd"
130 print grid$(1, 1)
140 print grid$(1, 2)
150 print grid$(2, 1)
160 print grid$(2, 2)
170 stop
