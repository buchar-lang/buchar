REM =============================================
REM File: tests\bglab\cases\ast_bubas\input.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 LET X = 0
20 FOR I = 1 TO 3
30 LET X = X + I * 2
40 NEXT I
50 IF X > 4 THEN PRINT X
