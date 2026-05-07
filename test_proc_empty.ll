; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.str.lit.1 = private unnamed_addr constant [14 x i8] c"Hi from sayHi\00", align 1
@.fmt.cstr = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  call void @sayHi()
  ret i32 0
}

define void @sayHi() {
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

declare i32 @printf(ptr, ...)
