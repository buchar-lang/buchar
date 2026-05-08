; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.str.lit.7 = private unnamed_addr constant [6 x i8] c"Hello\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.f64 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.fmt.bool = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.fmt.cstr = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  call void @write_i64(i64 42)
  call void @write_newline()
  call void @write_i64(i64 1)
  call void @write_i64(i64 2)
  call void @write_i64(i64 3)
  call void @write_newline()
  call void @write_cstr(ptr @.str.lit.7)
  call void @write_newline()
  call void @write_bool(i1 true)
  call void @write_newline()
  call void @write_bool(i1 false)
  call void @write_newline()
  call void @write_f64(double 3.500000e+00)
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

define void @write_cstr(ptr %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.cstr, ptr %0)
  ret void
}

define void @write_bool(i1 %0) {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = call i32 (ptr, ...) @printf(ptr @.fmt.bool, ptr %1)
  ret void
}

define void @write_f64(double %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.f64, double %0)
  ret void
}

declare i32 @printf(ptr, ...)
