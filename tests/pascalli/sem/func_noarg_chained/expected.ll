; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.str.lit.3 = private unnamed_addr constant [13 x i8] c"inner result\00", align 1
@.fmt.cstr = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca ptr, align 8
  %1 = call ptr @Outer()
  store ptr %1, ptr %0, align 8
  %2 = load ptr, ptr %0, align 8
  call void @write_cstr(ptr %2)
  call void @write_newline()
  ret i32 0
}

define ptr @Inner() {
entry:
  %0 = alloca ptr, align 8
  store ptr @.str.lit.3, ptr %0, align 8
  %1 = load ptr, ptr %0, align 8
  ret ptr %1
}

define ptr @Outer() {
entry:
  %0 = alloca ptr, align 8
  %1 = call ptr @Inner()
  store ptr %1, ptr %0, align 8
  %2 = load ptr, ptr %0, align 8
  ret ptr %2
}

define void @write_cstr(ptr %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.cstr, ptr %0)
  ret void
}

define void @write_newline() {
entry:
  %0 = call i32 (ptr, ...) @printf(ptr @.str.nl)
  ret void
}

declare i32 @printf(ptr, ...)
