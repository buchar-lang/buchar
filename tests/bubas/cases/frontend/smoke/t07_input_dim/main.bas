REM =============================================
REM File: tests\bubas\cases\frontend\smoke\t07_input_dim\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 dim a(5)
20 let a(1) = 42
30 let a(2) = a(1) + 8
40 print a(1)
50 print a(2)
60 input n
70 stop
