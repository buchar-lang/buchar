; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.str.lit.6 = private unnamed_addr constant [19 x i8] c"kilogram*second^-2\00", align 1
@.str.lit.8 = private unnamed_addr constant [19 x i8] c"kilogram*second^-2\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.fmt.buchar.qty.noeol = private unnamed_addr constant [8 x i8] c"%g [%s]\00", align 1

define i64 @main() {
entry:
  %0 = alloca double, align 8
  %1 = alloca double, align 8
  store double 1.000000e+01, ptr %0, align 8
  store double 1.000000e+01, ptr %1, align 8
  %2 = load double, ptr %0, align 8
  call void @buchar_print_quantity_noeol(double %2, ptr @.str.lit.6)
  call void @write_newline()
  %3 = load double, ptr %1, align 8
  call void @buchar_print_quantity_noeol(double %3, ptr @.str.lit.8)
  call void @write_newline()
  ret i64 0
}

define void @buchar_print_quantity_noeol(double %0, ptr %1) {
entry:
  %2 = call i32 (ptr, ...) @printf(ptr @.fmt.buchar.qty.noeol, double %0, ptr %1)
  ret void
}

define void @write_newline() {
entry:
  %0 = call i32 (ptr, ...) @printf(ptr @.str.nl)
  ret void
}

declare i32 @printf(ptr, ...)
