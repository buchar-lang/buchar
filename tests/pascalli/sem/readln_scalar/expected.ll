; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.f64 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.fmt.rd.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.rd.f64 = private unnamed_addr constant [4 x i8] c"%lf\00", align 1

define i32 @main() {
entry:
  %0 = alloca i64, align 8
  %1 = alloca double, align 8
  %2 = call i64 @read_i64()
  store i64 %2, ptr %0, align 4
  %3 = call double @read_f64()
  store double %3, ptr %1, align 8
  %4 = load i64, ptr %0, align 4
  call void @write_i64(i64 %4)
  call void @write_newline()
  %5 = load double, ptr %1, align 8
  call void @write_f64(double %5)
  call void @write_newline()
  ret i32 0
}

define i64 @read_i64() {
entry:
  %val = alloca i64, align 8
  %0 = call i32 (ptr, ...) @scanf(ptr @.fmt.rd.i64, ptr %val)
  %1 = load i64, ptr %val, align 4
  ret i64 %1
}

define double @read_f64() {
entry:
  %val = alloca double, align 8
  %0 = call i32 (ptr, ...) @scanf(ptr @.fmt.rd.f64, ptr %val)
  %1 = load double, ptr %val, align 8
  ret double %1
}

define void @write_i64(i64 %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.i64, i64 %0)
  ret void
}

define void @write_newline() {
entry:
  %0 = call i32 (ptr, ...) @printf(ptr @.str.nl)
  ret void
}

define void @write_f64(double %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.f64, double %0)
  ret void
}

declare i32 @printf(ptr, ...)

declare i32 @scanf(ptr, ...)
