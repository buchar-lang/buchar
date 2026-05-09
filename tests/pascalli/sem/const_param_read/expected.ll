; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = call i64 @Double(i64 5)
  call void @write_i64(i64 %0)
  call void @write_newline()
  %1 = call i64 @Double(i64 21)
  call void @write_i64(i64 %1)
  call void @write_newline()
  ret i32 0
}

define i64 @Double(i64 %0) {
entry:
  %1 = alloca i64, align 8
  store i64 %0, ptr %1, align 4
  %2 = alloca i64, align 8
  %3 = load i64, ptr %1, align 4
  %4 = mul i64 %3, 2
  store i64 %4, ptr %2, align 4
  %5 = load i64, ptr %2, align 4
  ret i64 %5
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
