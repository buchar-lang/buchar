; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca ptr, align 8
  store ptr @GetAnswer, ptr %0, align 8
  %1 = load ptr, ptr %0, align 8
  %2 = call i64 %1()
  %3 = load ptr, ptr %0, align 8
  call void @Use(ptr %3)
  ret i32 0
}

define i64 @GetAnswer() {
entry:
  %0 = alloca i64, align 8
  store i64 42, ptr %0, align 4
  %1 = load i64, ptr %0, align 4
  ret i64 %1
}

define void @Use(ptr %0) {
entry:
  %1 = alloca ptr, align 8
  store ptr %0, ptr %1, align 8
  %2 = load ptr, ptr %1, align 8
  %3 = call i64 %2()
  call void @write_i64(i64 %3)
  call void @write_newline()
  ret void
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
