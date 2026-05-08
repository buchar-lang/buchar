; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.f64 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca double, align 8
  %1 = alloca double, align 8
  store double 1.500000e+00, ptr %0, align 8
  store double 2.500000e+00, ptr %1, align 8
  %2 = load double, ptr %0, align 8
  %3 = load double, ptr %1, align 8
  %4 = fadd double %2, %3
  call void @write_f64(double %4)
  call void @write_newline()
  %5 = load double, ptr %0, align 8
  %6 = load double, ptr %1, align 8
  %7 = fmul double %5, %6
  call void @write_f64(double %7)
  call void @write_newline()
  %8 = load double, ptr %1, align 8
  %9 = load double, ptr %0, align 8
  %10 = fsub double %8, %9
  call void @write_f64(double %10)
  call void @write_newline()
  %11 = load double, ptr %1, align 8
  %12 = load double, ptr %0, align 8
  %13 = fdiv double %11, %12
  call void @write_f64(double %13)
  call void @write_newline()
  ret i32 0
}

define void @write_f64(double %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.f64, double %0)
  ret void
}

define void @write_newline() {
entry:
  %0 = call i32 (ptr, ...) @printf(ptr @.str.nl)
  ret void
}

declare i32 @printf(ptr, ...)
