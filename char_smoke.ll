; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.char = private unnamed_addr constant [3 x i8] c"%c\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca i64, align 8
  %1 = alloca i64, align 8
  store i64 65, ptr %0, align 4
  %2 = load i64, ptr %0, align 4
  call void @write_char_i64(i64 %2)
  call void @write_newline()
  %3 = load i64, ptr %0, align 4
  call void @write_i64(i64 %3)
  call void @write_newline()
  store i64 200, ptr %1, align 4
  %4 = load i64, ptr %1, align 4
  call void @write_i64(i64 %4)
  call void @write_newline()
  ret i32 0
}

define void @write_char_i64(i64 %0) {
entry:
  %1 = trunc i64 %0 to i32
  %2 = call i32 (ptr, ...) @printf(ptr @.fmt.char, i32 %1)
  ret void
}

define void @write_newline() {
entry:
  %0 = call i32 (ptr, ...) @printf(ptr @.str.nl)
  ret void
}

define void @write_i64(i64 %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.i64, i64 %0)
  ret void
}

declare i32 @printf(ptr, ...)
