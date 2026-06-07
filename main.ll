; ModuleID = 'bucle-module'
source_filename = "bucle-module"

define i64 @main() {
entry:
  %0 = alloca i64, i64 4, align 8
  %1 = alloca double, i64 6, align 8
  %2 = alloca i64, i64 24, align 8
  %3 = getelementptr inbounds i64, ptr %0, i64 0
  store i64 10, ptr %3, align 4
  %4 = getelementptr inbounds i64, ptr %0, i64 1
  store i64 20, ptr %4, align 4
  %5 = getelementptr inbounds i64, ptr %0, i64 2
  store i64 30, ptr %5, align 4
  %6 = getelementptr inbounds i64, ptr %0, i64 3
  store i64 40, ptr %6, align 4
  %7 = getelementptr inbounds double, ptr %1, i64 0
  store double 1.000000e+00, ptr %7, align 8
  %8 = getelementptr inbounds double, ptr %1, i64 1
  store double 2.000000e+00, ptr %8, align 8
  %9 = getelementptr inbounds double, ptr %1, i64 2
  store double 3.000000e+00, ptr %9, align 8
  %10 = getelementptr inbounds double, ptr %1, i64 3
  store double 4.000000e+00, ptr %10, align 8
  %11 = getelementptr inbounds double, ptr %1, i64 4
  store double 5.000000e+00, ptr %11, align 8
  %12 = getelementptr inbounds double, ptr %1, i64 5
  store double 6.000000e+00, ptr %12, align 8
  %13 = getelementptr inbounds i64, ptr %2, i64 0
  store i64 1, ptr %13, align 4
  %14 = getelementptr inbounds i64, ptr %2, i64 1
  store i64 2, ptr %14, align 4
  %15 = getelementptr inbounds i64, ptr %2, i64 2
  store i64 3, ptr %15, align 4
  %16 = getelementptr inbounds i64, ptr %2, i64 3
  store i64 4, ptr %16, align 4
  %17 = getelementptr inbounds i64, ptr %2, i64 4
  store i64 5, ptr %17, align 4
  %18 = getelementptr inbounds i64, ptr %2, i64 5
  store i64 6, ptr %18, align 4
  %19 = getelementptr inbounds i64, ptr %2, i64 6
  store i64 7, ptr %19, align 4
  %20 = getelementptr inbounds i64, ptr %2, i64 7
  store i64 8, ptr %20, align 4
  %21 = getelementptr inbounds i64, ptr %2, i64 8
  store i64 9, ptr %21, align 4
  %22 = getelementptr inbounds i64, ptr %2, i64 9
  store i64 10, ptr %22, align 4
  %23 = getelementptr inbounds i64, ptr %2, i64 10
  store i64 11, ptr %23, align 4
  %24 = getelementptr inbounds i64, ptr %2, i64 11
  store i64 12, ptr %24, align 4
  %25 = getelementptr inbounds i64, ptr %2, i64 12
  store i64 13, ptr %25, align 4
  %26 = getelementptr inbounds i64, ptr %2, i64 13
  store i64 14, ptr %26, align 4
  %27 = getelementptr inbounds i64, ptr %2, i64 14
  store i64 15, ptr %27, align 4
  %28 = getelementptr inbounds i64, ptr %2, i64 15
  store i64 16, ptr %28, align 4
  %29 = getelementptr inbounds i64, ptr %2, i64 16
  store i64 17, ptr %29, align 4
  %30 = getelementptr inbounds i64, ptr %2, i64 17
  store i64 18, ptr %30, align 4
  %31 = getelementptr inbounds i64, ptr %2, i64 18
  store i64 19, ptr %31, align 4
  %32 = getelementptr inbounds i64, ptr %2, i64 19
  store i64 20, ptr %32, align 4
  %33 = getelementptr inbounds i64, ptr %2, i64 20
  store i64 21, ptr %33, align 4
  %34 = getelementptr inbounds i64, ptr %2, i64 21
  store i64 22, ptr %34, align 4
  %35 = getelementptr inbounds i64, ptr %2, i64 22
  store i64 23, ptr %35, align 4
  %36 = getelementptr inbounds i64, ptr %2, i64 23
  store i64 24, ptr %36, align 4
  ret i64 0
}
