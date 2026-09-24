REM =============================================
REM File: tests\bubas\cases\compile\t44_static_array_3d_corners\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax

10 DIM VALUES(2, 3, 4)
20 LET VALUES(1, 1, 1) = 1
30 LET VALUES(2, 3, 4) = 24
40 PRINT VALUES(1, 1, 1)
50 PRINT VALUES(2, 3, 4)
60 STOP
