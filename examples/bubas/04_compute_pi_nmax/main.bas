REM =============================================
REM File: examples\bubas\04_compute_pi_nmax\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 let n = 20
20 let ax = 1
30 let at = n
40 gosub 1000
50 let pi1 = 4 * ar
60 let ax = 1 / 5
70 let at = n
80 gosub 1000
90 let a = ar
100 let ax = 1 / 239
110 let at = n
120 gosub 1000
130 let b = ar
140 let pi2 = 16 * a - 4 * b
150 print "Number of terms: ";
160 print n
170 print "Pi by classical arctan(1) Taylor series: ";
180 print pi1
190 print "Pi by Machin formula: ";
200 print pi2
210 stop
1000 let s = 0
1010 let p = ax
1020 let x2 = ax * ax
1030 let sg = 1
1040 for k = 0 to at - 1
1050 let s = s + sg * p / (2 * k + 1)
1060 let p = p * x2
1070 let sg = -sg
1080 next k
1090 let ar = s
1100 return
