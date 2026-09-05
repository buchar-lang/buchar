10 let t0 = timer
20 let c0 = ticks
30 let acc = 0
40 for i = 1 to 200000
50 let acc = acc + i * 0.5
60 next i
70 let t1 = timer
80 let c1 = ticks
90 print t1 >= t0
100 print t1 - t0 >= 0
110 print c1 > c0
120 let ms = msec
130 print ms > 1700000000000
140 print ms < 2524608000000
150 print acc > 0
160 stop
