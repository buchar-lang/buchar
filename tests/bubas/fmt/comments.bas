REM =============================================
REM File: tests\bubas\fmt\comments.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
REM Count down from three.
10 let n = 3
REM Loop body.
20 for i = 1 to 3
30 print n
40 let n = n - 1
50 next i
REM Done.
60 stop
