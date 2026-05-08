; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca i64, i64 3, align 8
  %1 = getelementptr inbounds i64, ptr %0, i64 0
  store i64 10, ptr %1, align 4
  %2 = getelementptr inbounds i64, ptr %0, i64 1
  store i64 20, ptr %2, align 4
  %3 = getelementptr inbounds i64, ptr %0, i64 2
  store i64 30, ptr %3, align 4
  %4 = getelementptr inbounds i64, ptr %0, i64 0
  %5 = load i64, ptr %4, align 4
  call void @write_i64(i64 %5)
  call void @write_newline()
  %6 = getelementptr inbounds i64, ptr %0, i64 1
  %7 = load i64, ptr %6, align 4
  call void @write_i64(i64 %7)
  call void @write_newline()
  %8 = getelementptr inbounds i64, ptr %0, i64 2
  %9 = load i64, ptr %8, align 4
  call void @write_i64(i64 %9)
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
