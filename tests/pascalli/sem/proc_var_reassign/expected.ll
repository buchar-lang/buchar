; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca ptr, align 8
  store ptr @PrintOne, ptr %0, align 8
  %1 = load ptr, ptr %0, align 8
  call void %1()
  store ptr @PrintTwo, ptr %0, align 8
  %2 = load ptr, ptr %0, align 8
  call void %2()
  ret i32 0
}

define void @PrintOne() {
entry:
  call void @write_i64(i64 1)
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

define void @PrintTwo() {
entry:
  call void @write_i64(i64 2)
  call void @write_newline()
  ret void
}

declare i32 @printf(ptr, ...)
