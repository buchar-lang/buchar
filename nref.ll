; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.fmt.buchar.i64.noeol = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.buchar.fixed.capacity = private unnamed_addr constant [76 x i8] c"runtime error: fixed-string capacity exceeded (length=%llu, capacity=%llu)\0A\00", align 1

define i64 @main() {
entry:
  %0 = alloca i64, align 8
  %1 = alloca i64, align 8
  store i64 4, ptr %0, align 4
  %2 = load i64, ptr %0, align 4
  store i64 %2, ptr %1, align 4
  %3 = load i64, ptr %1, align 4
  call void @buchar_print_i64_noeol(i64 %3)
  call void @write_newline()
  ret i64 0
}

define void @buchar_print_i64_noeol(i64 %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.buchar.i64.noeol, i64 %0)
  ret void
}

define void @write_newline() {
entry:
  %0 = call i32 (ptr, ...) @printf(ptr @.str.nl)
  ret void
}

declare i32 @printf(ptr, ...)

define internal void @buchar_fixed_string_capacity_error(i64 %0, i64 %1) {
entry:
  %2 = call i32 (ptr, ...) @printf(ptr @.fmt.buchar.fixed.capacity, i64 %0, i64 %1)
  call void @exit(i32 1)
  unreachable
}

declare void @exit(i32)
