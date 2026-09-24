REM =============================================
REM File: tests\bubas\cases\frontend\smoke\t17_argument_builtins\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 PRINT COMMANDCOUNT
20 PRINT COMMAND$(1)
30 FOR I = 1 TO COMMANDCOUNT
40 PRINT COMMAND$(I)
50 NEXT I
60 STOP
