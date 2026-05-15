; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca { i64, { i64 } }, align 8
  %1 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 0
  store i64 10, ptr %1, align 4
  %2 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 1
  %3 = getelementptr inbounds { i64 }, ptr %2, i32 0, i32 0
  store i64 99, ptr %3, align 4
  %4 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 0
  %5 = load i64, ptr %4, align 4
  call void @write_i64(i64 %5)
  call void @write_newline()
  %6 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 1
  %7 = getelementptr inbounds { i64 }, ptr %6, i32 0, i32 0
  %8 = load i64, ptr %7, align 4
  call void @write_i64(i64 %8)
  call void @write_newline()
  %9 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 1
  %10 = getelementptr inbounds { i64 }, ptr %9, i32 0, i32 0
  %11 = load i64, ptr %10, align 4
  %12 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 0
  %13 = load i64, ptr %12, align 4
  %14 = add i64 %11, %13
  %15 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 1
  %16 = getelementptr inbounds { i64 }, ptr %15, i32 0, i32 0
  store i64 %14, ptr %16, align 4
  %17 = getelementptr inbounds { i64, { i64 } }, ptr %0, i32 0, i32 1
  %18 = getelementptr inbounds { i64 }, ptr %17, i32 0, i32 0
  %19 = load i64, ptr %18, align 4
  call void @write_i64(i64 %19)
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
