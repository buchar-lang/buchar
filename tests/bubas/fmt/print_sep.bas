REM =============================================
REM File: tests\bubas\fmt\print_sep.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 print "a"; "b"
20 print "x", "y"
30 gosub 100
40 stop
100 print "sub"
110 return
