; ModuleID = 'bucle-module'
source_filename = "bucle-module"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }
%PascalString = type { i64, i64, ptr }

$bucle_arc_registry = comdat any

$bucle_arc_count = comdat any

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.f64 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.str.pascal_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kPascalStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.pascal_typename, i64 24, ptr @pascal_string_arc_destructor, ptr null, ptr null, ptr null }
@kPascalStringTypeId = internal global i32 0
@bucle_arc_registry = linkonce_odr global [64 x ptr] zeroinitializer, comdat
@bucle_arc_count = linkonce_odr global i32 1, comdat

define i32 @main() {
entry:
  call void @pascal_strings_init()
  %0 = alloca i64, align 8
  %1 = alloca double, align 8
  %2 = call i64 @pascal_abs_i64(i64 -42)
  store i64 %2, ptr %0, align 4
  %3 = load i64, ptr %0, align 4
  call void @write_i64(i64 %3)
  call void @write_newline()
  %4 = call double @pascal_abs_f64(double -3.140000e+00)
  store double %4, ptr %1, align 8
  %5 = load double, ptr %1, align 8
  call void @write_f64(double %5)
  call void @write_newline()
  store i64 25, ptr %0, align 4
  %6 = load i64, ptr %0, align 4
  call void @write_i64(i64 %6)
  call void @write_newline()
  store double 6.250000e+00, ptr %1, align 8
  %7 = load double, ptr %1, align 8
  call void @write_f64(double %7)
  call void @write_newline()
  %8 = call i64 @pascal_trunc(double 3.900000e+00)
  store i64 %8, ptr %0, align 4
  %9 = load i64, ptr %0, align 4
  call void @write_i64(i64 %9)
  call void @write_newline()
  %10 = call i64 @pascal_trunc(double -3.900000e+00)
  store i64 %10, ptr %0, align 4
  %11 = load i64, ptr %0, align 4
  call void @write_i64(i64 %11)
  call void @write_newline()
  %12 = call i64 @pascal_round(double 3.700000e+00)
  store i64 %12, ptr %0, align 4
  %13 = load i64, ptr %0, align 4
  call void @write_i64(i64 %13)
  call void @write_newline()
  %14 = call i64 @pascal_round(double 3.200000e+00)
  store i64 %14, ptr %0, align 4
  %15 = load i64, ptr %0, align 4
  call void @write_i64(i64 %15)
  call void @write_newline()
  %16 = call double @pascal_sqrt(double 9.000000e+00)
  store double %16, ptr %1, align 8
  %17 = load double, ptr %1, align 8
  call void @write_f64(double %17)
  call void @write_newline()
  store i64 9, ptr %0, align 4
  %18 = load i64, ptr %0, align 4
  call void @write_i64(i64 %18)
  call void @write_newline()
  store i64 11, ptr %0, align 4
  %19 = load i64, ptr %0, align 4
  call void @write_i64(i64 %19)
  call void @write_newline()
  %20 = call i64 @pascal_ord_bool(i1 true)
  store i64 %20, ptr %0, align 4
  %21 = load i64, ptr %0, align 4
  call void @write_i64(i64 %21)
  call void @write_newline()
  %22 = call i64 @pascal_ord_bool(i1 false)
  store i64 %22, ptr %0, align 4
  %23 = load i64, ptr %0, align 4
  call void @write_i64(i64 %23)
  call void @write_newline()
  ret i32 0
}

define void @pascal_strings_init() {
entry:
  %tid = load i32, ptr @kPascalStringTypeId, align 4
  %0 = icmp ne i32 %tid, 0
  br i1 %0, label %exit, label %do_reg

do_reg:                                           ; preds = %entry
  %new_tid = call i32 @bucle_arc_register_type(ptr @kPascalStringDesc)
  store i32 %new_tid, ptr @kPascalStringTypeId, align 4
  br label %exit

exit:                                             ; preds = %do_reg, %entry
  ret void
}

define i64 @pascal_abs_i64(i64 %0) {
entry:
  %1 = sub i64 0, %0
  %2 = icmp slt i64 %0, 0
  %3 = select i1 %2, i64 %1, i64 %0
  ret i64 %3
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

define double @pascal_abs_f64(double %0) {
entry:
  %1 = fneg double %0
  %2 = fcmp olt double %0, 0.000000e+00
  %3 = select i1 %2, double %1, double %0
  ret double %3
}

define void @write_f64(double %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.f64, double %0)
  ret void
}

define i64 @pascal_trunc(double %0) {
entry:
  %1 = call double @trunc(double %0)
  %2 = fptosi double %1 to i64
  ret i64 %2
}

define i64 @pascal_round(double %0) {
entry:
  %1 = call double @round(double %0)
  %2 = fptosi double %1 to i64
  ret i64 %2
}

define double @pascal_sqrt(double %0) {
entry:
  %1 = call double @sqrt(double %0)
  ret double %1
}

define i64 @pascal_ord_bool(i1 %0) {
entry:
  %1 = zext i1 %0 to i64
  ret i64 %1
}

declare i32 @printf(ptr, ...)

declare double @sqrt(double)

declare double @trunc(double)

declare double @round(double)

define i32 @bucle_arc_register_type(ptr %0) {
entry:
  %count = load i32, ptr @bucle_arc_count, align 4
  %idx = sext i32 %count to i64
  %slot = getelementptr inbounds [64 x ptr], ptr @bucle_arc_registry, i32 0, i64 %idx
  store ptr %0, ptr %slot, align 8
  %1 = add i32 %count, 1
  store i32 %1, ptr @bucle_arc_count, align 4
  ret i32 %count
}

define void @pascal_string_arc_destructor(ptr %0) {
entry:
  %1 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 2
  %data = load ptr, ptr %1, align 8
  call void @free(ptr %data)
  ret void
}

declare void @free(ptr)
