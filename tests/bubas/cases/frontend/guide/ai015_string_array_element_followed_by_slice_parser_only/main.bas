REM =============================================
REM File: tests\bubas\cases\frontend\guide\ai015_string_array_element_followed_by_slice_parser_only\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 DIM A$(3)
20 LET A$(1) = "abcdef"
30 LET ELEMENT$ = A$(1)
40 PRINT ELEMENT$(2 TO 4)
