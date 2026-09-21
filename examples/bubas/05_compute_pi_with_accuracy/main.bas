REM =============================================
REM File: examples\bubas\05_compute_pi_with_accuracy\main.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
10 let e = 0.000001
20 let ax = 1
30 let ae = e / 4
40 gosub 1000
50 let atan1 = av
60 let iter1 = ai
70 let pi1 = 4 * atan1
80 let ax = 1 / 5
90 let ae = e / 32
100 gosub 1000
110 let atan5 = av
120 let iter5 = ai
130 let ax = 1 / 239
140 let ae = e / 8
150 gosub 1000
160 let atan239 = av
170 let iter239 = ai
180 let pi2 = 16 * atan5 - 4 * atan239
190 let itm = iter5 + iter239
200 print "Required accuracy: ";
210 print e
220 print "Classical method: pi = 4 * arctan(1)"
230 print "pi =";
240 print pi1
250 print "iterations = ";
260 print iter1
270 print "Machin method: pi = 16 * arctan(1/5) - 4 * arctan(1/239)"
280 print "pi = ";
290 print pi2
300 print "iterations for arctan(1/5) = ";
310 print iter5
320 print "iterations for arctan(1/239) = ";
330 print iter239
340 print "total iterations = ";
350 print itm
360 stop
1000 let s = 0
1010 let k = 0
1020 let nu = ax
1030 let x2 = ax * ax
1040 let ai = 0
1050 let de = 2 * k + 1
1060 let tm = nu / de
1070 if ABS tm < ae then goto 1140
1080 let s = s + tm
1090 let ai = ai + 1
1100 let k = k + 1
1110 let nu = -nu * x2
1120 let de = 2 * k + 1
1130 let tm = nu / de
1135 goto 1070
1140 let av = s
1150 return
