; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.f64 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca i64, align 8
  %1 = alloca double, align 8
  %2 = alloca i64, align 8
  store i64 42, ptr %0, align 4
  store double 3.140000e+00, ptr %1, align 8
  store i64 7, ptr %2, align 4
  %3 = load i64, ptr %0, align 4
  call void @write_i64(i64 %3)
  call void @write_newline()
  %4 = load double, ptr %1, align 8
  call void @write_f64(double %4)
  call void @write_newline()
  %5 = load i64, ptr %2, align 4
  call void @write_i64(i64 %5)
  call void @write_newline()
  %6 = load i64, ptr %0, align 4
  %7 = load i64, ptr %2, align 4
  %8 = add i64 %6, %7
  call void @write_i64(i64 %8)
  call void @write_newline()
  ret i32 0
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
