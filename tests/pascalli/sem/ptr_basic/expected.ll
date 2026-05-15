; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca ptr, align 8
  %1 = alloca i64, align 8
  %2 = call ptr @malloc(i64 8)
  store ptr %2, ptr %0, align 8
  %3 = load ptr, ptr %0, align 8
  store i64 42, ptr %3, align 4
  %4 = load ptr, ptr %0, align 8
  %5 = load i64, ptr %4, align 4
  store i64 %5, ptr %1, align 4
  %6 = load i64, ptr %1, align 4
  call void @write_i64(i64 %6)
  call void @write_newline()
  %7 = load ptr, ptr %0, align 8
  %8 = load i64, ptr %7, align 4
  %9 = add i64 %8, 1
  %10 = load ptr, ptr %0, align 8
  store i64 %9, ptr %10, align 4
  %11 = load ptr, ptr %0, align 8
  %12 = load i64, ptr %11, align 4
  call void @write_i64(i64 %12)
  call void @write_newline()
  %13 = load ptr, ptr %0, align 8
  call void @free(ptr %13)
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

declare ptr @malloc(i64)

declare void @free(ptr)

declare i32 @printf(ptr, ...)
