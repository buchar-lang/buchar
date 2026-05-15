; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca { i64 }, align 8
  %1 = getelementptr inbounds { i64 }, ptr %0, i32 0, i32 0
  store i64 10, ptr %1, align 4
  %2 = getelementptr inbounds { i64 }, ptr %0, i32 0, i32 0
  %3 = load i64, ptr %2, align 4
  call void @show(i64 %3)
  %4 = load { i64 }, ptr %0, align 4
  call void @increment(ptr %0)
  %5 = getelementptr inbounds { i64 }, ptr %0, i32 0, i32 0
  %6 = load i64, ptr %5, align 4
  call void @show(i64 %6)
  %7 = load { i64 }, ptr %0, align 4
  call void @increment(ptr %0)
  %8 = load { i64 }, ptr %0, align 4
  call void @increment(ptr %0)
  %9 = getelementptr inbounds { i64 }, ptr %0, i32 0, i32 0
  %10 = load i64, ptr %9, align 4
  call void @show(i64 %10)
  ret i32 0
}

define void @increment(ptr %0) {
entry:
  %1 = getelementptr inbounds { i64 }, ptr %0, i32 0, i32 0
  %2 = load i64, ptr %1, align 4
  %3 = add i64 %2, 1
  %4 = getelementptr inbounds { i64 }, ptr %0, i32 0, i32 0
  store i64 %3, ptr %4, align 4
  ret void
}

define void @show(i64 %0) {
entry:
  %1 = alloca i64, align 8
  store i64 %0, ptr %1, align 4
  %2 = load i64, ptr %1, align 4
  call void @write_i64(i64 %2)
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

declare i32 @printf(ptr, ...)
