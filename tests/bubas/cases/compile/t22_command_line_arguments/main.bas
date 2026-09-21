REM =============================================
REM File: tests\bubas\cases\compile\t22_command_line_arguments\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 PRINT COMMANDCOUNT
20 PRINT COMMAND$(1)
30 PRINT COMMAND$(2)
40 LET A$ = COMMAND$(4)
50 PRINT A$
60 PRINT COMMAND$(5)
70 PRINT COMMAND$(7)
80 PRINT COMMAND$(8) = ""
90 PRINT COMMAND$ 1
100 STOP
