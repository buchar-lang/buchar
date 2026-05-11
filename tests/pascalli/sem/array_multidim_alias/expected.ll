; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca i64, i64 12, align 8
  %1 = alloca i64, align 8
  %2 = alloca i64, align 8
  %3 = getelementptr inbounds i64, ptr %0, i64 0
  %4 = getelementptr inbounds i64, ptr %3, i64 0
  store i64 10, ptr %4, align 4
  %5 = getelementptr inbounds i64, ptr %0, i64 0
  %6 = getelementptr inbounds i64, ptr %5, i64 1
  store i64 20, ptr %6, align 4
  %7 = getelementptr inbounds i64, ptr %0, i64 4
  %8 = getelementptr inbounds i64, ptr %7, i64 0
  store i64 30, ptr %8, align 4
  %9 = getelementptr inbounds i64, ptr %0, i64 4
  %10 = getelementptr inbounds i64, ptr %9, i64 1
  store i64 40, ptr %10, align 4
  %11 = getelementptr inbounds i64, ptr %0, i64 0
  %12 = getelementptr inbounds i64, ptr %11, i64 0
  %13 = load i64, ptr %12, align 4
  %14 = getelementptr inbounds i64, ptr %0, i64 0
  %15 = getelementptr inbounds i64, ptr %14, i64 1
  %16 = load i64, ptr %15, align 4
  %17 = add i64 %13, %16
  %18 = getelementptr inbounds i64, ptr %0, i64 4
  %19 = getelementptr inbounds i64, ptr %18, i64 0
  %20 = load i64, ptr %19, align 4
  %21 = add i64 %17, %20
  %22 = getelementptr inbounds i64, ptr %0, i64 4
  %23 = getelementptr inbounds i64, ptr %22, i64 1
  %24 = load i64, ptr %23, align 4
  %25 = add i64 %21, %24
  store i64 %25, ptr %1, align 4
  %26 = load i64, ptr %1, align 4
  call void @write_i64(i64 %26)
  call void @write_newline()
  ret i32 0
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
