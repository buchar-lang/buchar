; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.str.lit.1 = private unnamed_addr constant [21 x i8] c"Hello from bare call\00", align 1
@.str.lit.2 = private unnamed_addr constant [23 x i8] c"Goodbye from bare call\00", align 1
@.fmt.cstr = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  call void @SayHello()
  call void @SayBye()
  ret i32 0
}

define void @SayHello() {
entry:
  call void @write_cstr(ptr @.str.lit.1)
  call void @write_newline()
  ret void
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

define void @SayBye() {
entry:
  call void @write_cstr(ptr @.str.lit.2)
  call void @write_newline()
  ret void
}

declare i32 @printf(ptr, ...)
