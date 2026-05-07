; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.str.lit.2 = private unnamed_addr constant [20 x i8] c"What is your name: \00", align 1
@.str.lit.4 = private unnamed_addr constant [15 x i8] c"Your name is: \00", align 1
@.fmt.cstr = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@_read_line_buf = private global [256 x i8] zeroinitializer, align 1
@stdin = external global ptr

define i32 @main() {
entry:
  %0 = alloca ptr, align 8
  call void @write_cstr(ptr @.str.lit.2)
  %1 = call ptr @read_line()
  store ptr %1, ptr %0, align 8
  %2 = load ptr, ptr %0, align 8
  call void @write_cstr(ptr @.str.lit.4)
  call void @write_cstr(ptr %2)
  ret i32 0
}

define void @write_cstr(ptr %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.cstr, ptr %0)
  ret void
}

define ptr @read_line() {
entry:
  %0 = load ptr, ptr @stdin, align 8
  %1 = call ptr @fgets(ptr @_read_line_buf, i32 256, ptr %0)
  ret ptr @_read_line_buf
}

declare i32 @printf(ptr, ...)

declare ptr @fgets(ptr, i32, ptr)
