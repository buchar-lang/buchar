REM =============================================
REM File: tests\bubas\cases\frontend\guide\ai014_string_slice_parser_only\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 LET A$ = "abcdef"
20 PRINT A$(2 TO 4)
30 PRINT A$(TO 3)
40 PRINT A$(5 TO)
50 PRINT "hello world"(1 TO 5)
