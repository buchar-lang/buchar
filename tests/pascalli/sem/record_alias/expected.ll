; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca { i64, i64 }, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 5, ptr %1, align 4
  %2 = getelementptr inbounds { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 3, ptr %2, align 4
  %3 = getelementptr inbounds { i64, i64 }, ptr %0, i32 0, i32 0
  %4 = load i64, ptr %3, align 4
  call void @write_i64(i64 %4)
  call void @write_newline()
  %5 = getelementptr inbounds { i64, i64 }, ptr %0, i32 0, i32 1
  %6 = load i64, ptr %5, align 4
  call void @write_i64(i64 %6)
  call void @write_newline()
  %7 = getelementptr inbounds { i64, i64 }, ptr %0, i32 0, i32 0
  %8 = load i64, ptr %7, align 4
  %9 = getelementptr inbounds { i64, i64 }, ptr %0, i32 0, i32 1
  %10 = load i64, ptr %9, align 4
  %11 = call i64 @area(i64 %8, i64 %10)
  call void @write_i64(i64 %11)
  call void @write_newline()
  ret i32 0
}

define i64 @area(i64 %0, i64 %1) {
entry:
  %2 = alloca i64, align 8
  store i64 %0, ptr %2, align 4
  %3 = alloca i64, align 8
  store i64 %1, ptr %3, align 4
  %4 = alloca i64, align 8
  %5 = load i64, ptr %2, align 4
  %6 = load i64, ptr %3, align 4
  %7 = mul i64 %5, %6
  store i64 %7, ptr %4, align 4
  %8 = load i64, ptr %4, align 4
  ret i64 %8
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
