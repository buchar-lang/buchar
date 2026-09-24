REM =============================================
REM File: tests\bubas\cases\compile\t30_function_noarg_returns_string\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 DEF FN GETMESSAGE$() = "NoArg works"
20 LET S$ = FN GETMESSAGE$()
30 PRINT S$
40 STOP
