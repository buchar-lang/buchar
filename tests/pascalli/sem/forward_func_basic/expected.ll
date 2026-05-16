; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = call i64 @Bar()
  call void @write_i64(i64 %0)
  call void @write_newline()
  ret i32 0
}

define i64 @Foo() {
entry:
  %0 = alloca i64, align 8
  store i64 42, ptr %0, align 4
  %1 = load i64, ptr %0, align 4
  ret i64 %1
}

define i64 @Bar() {
entry:
  %0 = alloca i64, align 8
  %1 = call i64 @Foo()
  store i64 %1, ptr %0, align 4
  %2 = load i64, ptr %0, align 4
  ret i64 %2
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
