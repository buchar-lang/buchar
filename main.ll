; ModuleID = 'bucle-module'
source_filename = "bucle-module"

%BubasString = type { i64, ptr }

@.fmt.bubas.num = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.fmt.bubas.str = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.bubas.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.fmt.bubas.tab = private unnamed_addr constant [2 x i8] c"\09\00", align 1
@.fmt.bubas.in.f64 = private unnamed_addr constant [4 x i8] c"%lf\00", align 1

define i32 @main() {
entry:
  %0 = alloca i64, align 8
  %1 = alloca i64, i64 256, align 8
  %2 = alloca i64, align 8
  store i64 10, ptr %0, align 4
  store i64 0, ptr %2, align 4
  call void @bubas_rng_init()
  %3 = alloca double, align 8
  %4 = alloca double, align 8
  %5 = alloca double, align 8
  br label %sm_dispatch

sm_dispatch:                                      ; preds = %sm_line50, %sm_line40, %sm_line30, %sm_line20, %sm_line10, %entry
  %6 = load i64, ptr %0, align 4
  %7 = icmp eq i64 %6, 10
  br i1 %7, label %sm_line10, label %sm_check20

sm_check20:                                       ; preds = %sm_dispatch
  %8 = load i64, ptr %0, align 4
  %9 = icmp eq i64 %8, 20
  br i1 %9, label %sm_line20, label %sm_check30

sm_check30:                                       ; preds = %sm_check20
  %10 = load i64, ptr %0, align 4
  %11 = icmp eq i64 %10, 30
  br i1 %11, label %sm_line30, label %sm_check40

sm_check40:                                       ; preds = %sm_check30
  %12 = load i64, ptr %0, align 4
  %13 = icmp eq i64 %12, 40
  br i1 %13, label %sm_line40, label %sm_check50

sm_check50:                                       ; preds = %sm_check40
  %14 = load i64, ptr %0, align 4
  %15 = icmp eq i64 %14, 50
  br i1 %15, label %sm_line50, label %sm_check60

sm_check60:                                       ; preds = %sm_check50
  %16 = load i64, ptr %0, align 4
  %17 = icmp eq i64 %16, 60
  br i1 %17, label %sm_line60, label %sm_done

sm_done:                                          ; preds = %sm_check60
  ret i32 0

sm_line10:                                        ; preds = %sm_dispatch
  %18 = load double, ptr %3, align 8
  %19 = call double @bubas_input_number()
  store double %19, ptr %3, align 8
  store i64 20, ptr %0, align 4
  br label %sm_dispatch

sm_line20:                                        ; preds = %sm_check20
  %20 = load double, ptr %3, align 8
  %21 = load double, ptr %3, align 8
  %22 = fmul double %21, 2.000000e+00
  store double %22, ptr %4, align 8
  store i64 30, ptr %0, align 4
  br label %sm_dispatch

sm_line30:                                        ; preds = %sm_check30
  %23 = load double, ptr %4, align 8
  call void @bubas_print_number(double %23)
  call void @bubas_print_newline()
  store i64 40, ptr %0, align 4
  br label %sm_dispatch

sm_line40:                                        ; preds = %sm_check40
  %24 = load double, ptr %5, align 8
  %25 = call double @bubas_input_number()
  store double %25, ptr %5, align 8
  store i64 50, ptr %0, align 4
  br label %sm_dispatch

sm_line50:                                        ; preds = %sm_check50
  %26 = load double, ptr %5, align 8
  call void @bubas_print_number(double %26)
  call void @bubas_print_newline()
  store i64 60, ptr %0, align 4
  br label %sm_dispatch

sm_line60:                                        ; preds = %sm_check60
  ret i32 0
}

define void @bubas_rng_init() {
entry:
  call void @srand(i32 42)
  ret void
}

define double @bubas_input_number() {
entry:
  %val = alloca double, align 8
  %0 = call i32 (ptr, ...) @scanf(ptr @.fmt.bubas.in.f64, ptr %val)
  %1 = load double, ptr %val, align 8
  ret double %1
}

define void @bubas_print_number(double %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.bubas.num, double %0)
  ret void
}

define void @bubas_print_string(ptr %0) {
entry:
  %1 = getelementptr inbounds nuw %BubasString, ptr %0, i32 0, i32 1
  %data = load ptr, ptr %1, align 8
  %2 = call i32 (ptr, ...) @printf(ptr @.fmt.bubas.str, ptr %data)
  ret void
}

define void @bubas_print_newline() {
entry:
  %0 = call i32 (ptr, ...) @printf(ptr @.fmt.bubas.nl)
  ret void
}

define void @bubas_print_tab() {
entry:
  %0 = call i32 (ptr, ...) @printf(ptr @.fmt.bubas.tab)
  ret void
}

declare i32 @printf(ptr, ...)

declare i32 @scanf(ptr, ...)

declare void @srand(i32)
