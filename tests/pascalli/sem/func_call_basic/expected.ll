; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca i64, align 8
  %1 = call i64 @Add(i64 3, i64 4)
  store i64 %1, ptr %0, align 4
  %2 = load i64, ptr %0, align 4
  call void @write_i64(i64 %2)
  call void @write_newline()
  ret i32 0
}

define i64 @Add(i64 %0, i64 %1) {
entry:
  %2 = alloca i64, align 8
  store i64 %0, ptr %2, align 4
  %3 = alloca i64, align 8
  store i64 %1, ptr %3, align 4
  %4 = alloca i64, align 8
  %5 = load i64, ptr %2, align 4
  %6 = load i64, ptr %3, align 4
  %7 = add i64 %5, %6
  store i64 %7, ptr %4, align 4
  %8 = load i64, ptr %4, align 4
  ret i64 %8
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

declare i32 @printf(ptr, ...)
