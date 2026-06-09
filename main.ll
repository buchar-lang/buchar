; ModuleID = 'bucle-module'
source_filename = "bucle-module"

%BucleArcTypeDesc = type { ptr, i64, ptr, ptr, ptr, ptr }
%BucharString = type { i64, i64, ptr }
%BucleArcHeader = type { i64, i32, i32 }

@.str.lit.1 = private unnamed_addr constant [15 x i8] c"===floats=====\00", align 1
@.str.lit.29 = private unnamed_addr constant [17 x i8] c"===SI units=====\00", align 1
@.str.lit.51 = private unnamed_addr constant [29 x i8] c"quantity[kilogram*second^-2]\00", align 1
@.str.lit.53 = private unnamed_addr constant [9 x i8] c"kilogram\00", align 1
@.str.lit.55 = private unnamed_addr constant [20 x i8] c"quantity[second^-2]\00", align 1
@.str.lit.57 = private unnamed_addr constant [6 x i8] c"hertz\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.fmt.buchar.f64.noeol = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.fmt.buchar.str.noeol = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.fmt.buchar.qty.noeol = private unnamed_addr constant [8 x i8] c"%g [%s]\00", align 1
@kBucharStringTypeId = internal global i32 0
@.str.buchar_typename = private unnamed_addr constant [7 x i8] c"string\00", align 1
@kBucharStringDesc = internal constant %BucleArcTypeDesc { ptr @.str.buchar_typename, i64 24, ptr @buchar_string_arc_destructor, ptr null, ptr null, ptr null }
@bucle_arc_registry = internal global [64 x ptr] zeroinitializer
@bucle_arc_count = internal global i32 1

define i64 @main() {
entry:
  %0 = alloca double, align 8
  %1 = alloca double, align 8
  %2 = alloca double, align 8
  %3 = alloca double, align 8
  %4 = alloca double, align 8
  %5 = alloca double, align 8
  %6 = alloca double, align 8
  %7 = alloca double, align 8
  %8 = alloca double, align 8
  %9 = alloca double, align 8
  %10 = call ptr @buchar_string_from_literal(ptr @.str.lit.1, i64 14)
  call void @buchar_print_string_noeol(ptr %10)
  call void @write_newline()
  store double 2.000000e+00, ptr %0, align 8
  store double 1.800000e+01, ptr %1, align 8
  %11 = load double, ptr %1, align 8
  %12 = load double, ptr %0, align 8
  %13 = fdiv double %11, %12
  store double %13, ptr %2, align 8
  %14 = load double, ptr %1, align 8
  %15 = load double, ptr %0, align 8
  %16 = fdiv double %14, %15
  %17 = call double @pow(double %16, double 5.000000e-01)
  store double %17, ptr %3, align 8
  %18 = load double, ptr %1, align 8
  call void @buchar_print_f64_noeol(double %18)
  call void @write_newline()
  %19 = load double, ptr %0, align 8
  call void @buchar_print_f64_noeol(double %19)
  call void @write_newline()
  %20 = load double, ptr %2, align 8
  call void @buchar_print_f64_noeol(double %20)
  call void @write_newline()
  %21 = load double, ptr %3, align 8
  call void @buchar_print_f64_noeol(double %21)
  call void @write_newline()
  %22 = call ptr @buchar_string_from_literal(ptr @.str.lit.29, i64 16)
  call void @buchar_print_string_noeol(ptr %22)
  call void @write_newline()
  store double 2.000000e+00, ptr %4, align 8
  store double 3.000000e+00, ptr %5, align 8
  %23 = load double, ptr %5, align 8
  %24 = load double, ptr %4, align 8
  %25 = fdiv double %23, %24
  store double %25, ptr %6, align 8
  %26 = load double, ptr %5, align 8
  %27 = load double, ptr %4, align 8
  %28 = fdiv double %26, %27
  %29 = call double @pow(double %28, double 5.000000e-01)
  store double %29, ptr %7, align 8
  %30 = load double, ptr %5, align 8
  call void @buchar_print_quantity_noeol(double %30, ptr @.str.lit.51)
  call void @write_newline()
  %31 = load double, ptr %4, align 8
  call void @buchar_print_quantity_noeol(double %31, ptr @.str.lit.53)
  call void @write_newline()
  %32 = load double, ptr %6, align 8
  call void @buchar_print_quantity_noeol(double %32, ptr @.str.lit.55)
  call void @write_newline()
  %33 = load double, ptr %7, align 8
  call void @buchar_print_quantity_noeol(double %33, ptr @.str.lit.57)
  call void @write_newline()
  store double 5.000000e+00, ptr %8, align 8
  %34 = load double, ptr %8, align 8
  store double %34, ptr %9, align 8
  ret i64 0
}

define ptr @buchar_string_from_literal(ptr %0, i64 %1) {
entry:
  %s = call ptr @buchar_string_alloc(i64 %1)
  %2 = getelementptr inbounds nuw %BucharString, ptr %s, i32 0, i32 2
  %data = load ptr, ptr %2, align 8
  %3 = call ptr @memcpy(ptr %data, ptr %0, i64 %1)
  %term = getelementptr i8, ptr %data, i64 %1
  store i8 0, ptr %term, align 1
  %4 = getelementptr inbounds nuw %BucharString, ptr %s, i32 0, i32 0
  store i64 %1, ptr %4, align 4
  ret ptr %s
}

define void @buchar_print_string_noeol(ptr %0) {
entry:
  %1 = getelementptr inbounds nuw %BucharString, ptr %0, i32 0, i32 2
  %data = load ptr, ptr %1, align 8
  %2 = call i32 (ptr, ...) @printf(ptr @.fmt.buchar.str.noeol, ptr %data)
  ret void
}

define void @write_newline() {
entry:
  %0 = call i32 (ptr, ...) @printf(ptr @.str.nl)
  ret void
}

declare double @pow(double, double)

define void @buchar_print_f64_noeol(double %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.buchar.f64.noeol, double %0)
  ret void
}

define void @buchar_print_quantity_noeol(double %0, ptr %1) {
entry:
  %2 = call i32 (ptr, ...) @printf(ptr @.fmt.buchar.qty.noeol, double %0, ptr %1)
  ret void
}

declare i32 @printf(ptr, ...)

define internal ptr @buchar_string_alloc(i64 %0) {
entry:
  call void @buchar_strings_init()
  %tid = load i32, ptr @kBucharStringTypeId, align 4
  %s = call ptr @bucle_arc_alloc(i32 %tid)
  %1 = getelementptr inbounds nuw %BucharString, ptr %s, i32 0, i32 0
  store i64 0, ptr %1, align 4
  %2 = getelementptr inbounds nuw %BucharString, ptr %s, i32 0, i32 1
  store i64 %0, ptr %2, align 4
  %dsz = add i64 %0, 1
  %data = call ptr @malloc(i64 %dsz)
  store i8 0, ptr %data, align 1
  %3 = getelementptr inbounds nuw %BucharString, ptr %s, i32 0, i32 2
  store ptr %data, ptr %3, align 8
  ret ptr %s
}

declare ptr @memcpy(ptr, ptr, i64)

declare ptr @malloc(i64)

define ptr @bucle_arc_alloc(i32 %0) {
entry:
  %idx = sext i32 %0 to i64
  %slot = getelementptr inbounds [64 x ptr], ptr @bucle_arc_registry, i32 0, i64 %idx
  %desc = load ptr, ptr %slot, align 8
  %szp = getelementptr inbounds nuw %BucleArcTypeDesc, ptr %desc, i32 0, i32 1
  %psize = load i64, ptr %szp, align 4
  %total = add i64 16, %psize
  %hdr = call ptr @malloc(i64 %total)
  %1 = getelementptr inbounds nuw %BucleArcHeader, ptr %hdr, i32 0, i32 0
  store i64 1, ptr %1, align 4
  %2 = getelementptr inbounds nuw %BucleArcHeader, ptr %hdr, i32 0, i32 1
  store i32 %0, ptr %2, align 4
  %3 = getelementptr inbounds nuw %BucleArcHeader, ptr %hdr, i32 0, i32 2
  store i32 0, ptr %3, align 4
  %payload = getelementptr i8, ptr %hdr, i64 16
  ret ptr %payload
}

define void @buchar_strings_init() {
entry:
  %tid = load i32, ptr @kBucharStringTypeId, align 4
  %0 = icmp ne i32 %tid, 0
  br i1 %0, label %exit, label %do_reg

do_reg:                                           ; preds = %entry
  %new_tid = call i32 @bucle_arc_register_type(ptr @kBucharStringDesc)
  store i32 %new_tid, ptr @kBucharStringTypeId, align 4
  br label %exit

exit:                                             ; preds = %do_reg, %entry
  ret void
}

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

define void @buchar_string_arc_destructor(ptr %0) {
entry:
  %1 = getelementptr inbounds nuw %BucharString, ptr %0, i32 0, i32 2
  %data = load ptr, ptr %1, align 8
  call void @free(ptr %data)
  ret void
}

declare void @free(ptr)
