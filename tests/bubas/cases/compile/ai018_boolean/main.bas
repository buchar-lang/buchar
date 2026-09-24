REM =============================================
REM File: tests\bubas\cases\compile\ai018_boolean\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 IF A > 0 AND B > 0 THEN PRINT "both"
20 IF A > 0 OR B > 0 THEN PRINT "either"
30 IF NOT A < 5 THEN PRINT "not small"
