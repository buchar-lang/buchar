REM =============================================
REM File: tests\bubas\cases\compile\ai024_command_line_arguments\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 PRINT COMMANDCOUNT
20 PRINT COMMAND$(1)
30 LET A$ = COMMAND$(2)
40 PRINT A$
