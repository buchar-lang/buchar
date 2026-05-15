; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca ptr, align 8
  %1 = alloca ptr, align 8
  %2 = call ptr @malloc(i64 8)
  store ptr %2, ptr %0, align 8
  %3 = call ptr @malloc(i64 8)
  store ptr %3, ptr %1, align 8
  %4 = load ptr, ptr %0, align 8
  store i64 10, ptr %4, align 4
  %5 = load ptr, ptr %1, align 8
  store i64 20, ptr %5, align 4
  %6 = load ptr, ptr %0, align 8
  %7 = load i64, ptr %6, align 4
  call void @write_i64(i64 %7)
  call void @write_newline()
  %8 = load ptr, ptr %1, align 8
  %9 = load i64, ptr %8, align 4
  call void @write_i64(i64 %9)
  call void @write_newline()
  %10 = load ptr, ptr %0, align 8
  %11 = load i64, ptr %10, align 4
  %12 = load ptr, ptr %1, align 8
  %13 = load i64, ptr %12, align 4
  %14 = add i64 %11, %13
  call void @write_i64(i64 %14)
  call void @write_newline()
  %15 = load ptr, ptr %0, align 8
  call void @free(ptr %15)
  %16 = load ptr, ptr %1, align 8
  call void @free(ptr %16)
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
