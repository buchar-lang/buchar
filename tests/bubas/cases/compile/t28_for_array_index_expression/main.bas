REM =============================================
REM File: tests\bubas\cases\compile\t28_for_array_index_expression\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 DIM VALUES(5)
20 LET VALUES(1) = 10
30 LET VALUES(2) = 20
40 LET VALUES(3) = 30
50 LET VALUES(4) = 40
60 LET VALUES(5) = 50
70 LET TOTAL = 0
80 FOR INDEXVALUE = 0 TO 3
90 LET TOTAL = TOTAL + VALUES(INDEXVALUE + 1)
100 NEXT INDEXVALUE
110 PRINT TOTAL
120 STOP
