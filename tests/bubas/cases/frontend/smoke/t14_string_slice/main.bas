REM =============================================
REM File: tests\bubas\cases\frontend\smoke\t14_string_slice\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 let s$ = "abcdefgh"
20 print s$(1 to 3)
30 print s$(4 to 6)
40 print s$(to 3)
50 print s$(5 to)
60 print "hello world"(1 to 5)
70 let tmp$ = "prefix" + "suffix"
80 print tmp$(2 to 7)
90 let t$ = s$(2 to 4)
100 print t$
110 let u$ = "ABCDEF"(3 to)
120 print u$
130 stop
