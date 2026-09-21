REM =============================================
REM File: tests\bubas\cases\frontend\smoke\t12_string_var\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 let a$ = "hello"
20 let b$ = "world"
30 print a$
40 print b$
50 print "greeting: " + a$
60 print CHR$(65)
70 print STR$(42)
80 print CODE("A")
90 print VAL("3.14")
100 let c$ = CHR$(72) + CHR$(105)
110 print c$
120 let n = CODE(a$)
130 print n
140 stop
