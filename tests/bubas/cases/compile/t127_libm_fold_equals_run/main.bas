REM =============================================
REM File: tests\bubas\cases\compile\t127_libm_fold_equals_run\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
REM
REM BUCLE/LIBM-FOLD: a libm call the compiler folds gives the value the
REM program computes. Each function is evaluated on a literal, which the
REM backend folds, and on the same number read by INPUT, which the program
REM computes. Every input is one where the C runtime's own function rounds
REM differently from the program's library, so a fold made with the host's
REM library prints DIFFERS.
10 INPUT X
20 LET F = SIN(2.5)
30 LET R = SIN(X)
40 IF F = R THEN PRINT "SIN SAME"
50 IF F <> R THEN PRINT "SIN DIFFERS"
60 INPUT X
70 LET F = COS(7.07)
80 LET R = COS(X)
90 IF F = R THEN PRINT "COS SAME"
100 IF F <> R THEN PRINT "COS DIFFERS"
110 INPUT X
120 LET F = TAN(0.61)
130 LET R = TAN(X)
140 IF F = R THEN PRINT "TAN SAME"
150 IF F <> R THEN PRINT "TAN DIFFERS"
160 INPUT X
170 LET F = ASN(0.853)
180 LET R = ASN(X)
190 IF F = R THEN PRINT "ASN SAME"
200 IF F <> R THEN PRINT "ASN DIFFERS"
210 INPUT X
220 LET F = ACS(-0.7)
230 LET R = ACS(X)
240 IF F = R THEN PRINT "ACS SAME"
250 IF F <> R THEN PRINT "ACS DIFFERS"
260 INPUT X
270 LET F = ATN(4.3)
280 LET R = ATN(X)
290 IF F = R THEN PRINT "ATN SAME"
300 IF F <> R THEN PRINT "ATN DIFFERS"
310 INPUT X
320 LET F = EXP(19.71)
330 LET R = EXP(X)
340 IF F = R THEN PRINT "EXP SAME"
350 IF F <> R THEN PRINT "EXP DIFFERS"
360 INPUT X
370 LET F = LN(0.77440884719087)
380 LET R = LN(X)
390 IF F = R THEN PRINT "LN SAME"
400 IF F <> R THEN PRINT "LN DIFFERS"
410 INPUT X
420 INPUT Y
430 LET F = 8.05 ^ 3.753
440 LET R = X ^ Y
450 IF F = R THEN PRINT "POW SAME"
460 IF F <> R THEN PRINT "POW DIFFERS"
470 STOP
