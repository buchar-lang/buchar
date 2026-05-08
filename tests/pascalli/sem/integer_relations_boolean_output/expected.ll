; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.bool = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.true = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.false = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca i1, align 1
  store i1 true, ptr %0, align 1
  %1 = load i1, ptr %0, align 1
  call void @write_bool(i1 %1)
  call void @write_newline()
  store i1 true, ptr %0, align 1
  %2 = load i1, ptr %0, align 1
  call void @write_bool(i1 %2)
  call void @write_newline()
  store i1 false, ptr %0, align 1
  %3 = load i1, ptr %0, align 1
  call void @write_bool(i1 %3)
  call void @write_newline()
  store i1 true, ptr %0, align 1
  %4 = load i1, ptr %0, align 1
  call void @write_bool(i1 %4)
  call void @write_newline()
  store i1 false, ptr %0, align 1
  %5 = load i1, ptr %0, align 1
  call void @write_bool(i1 %5)
  call void @write_newline()
  store i1 true, ptr %0, align 1
  %6 = load i1, ptr %0, align 1
  call void @write_bool(i1 %6)
  call void @write_newline()
  ret i32 0
}

define void @write_bool(i1 %0) {
entry:
  %1 = select i1 %0, ptr @.str.true, ptr @.str.false
  %2 = call i32 (ptr, ...) @printf(ptr @.fmt.bool, ptr %1)
  ret void
}

define void @write_newline() {
entry:
  %0 = call i32 (ptr, ...) @printf(ptr @.str.nl)
  ret void
}

declare i32 @printf(ptr, ...)
