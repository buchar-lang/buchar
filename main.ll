; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.buchar.i64 = private unnamed_addr constant [6 x i8] c"%lld\0A\00", align 1

define i64 @main() {
entry:
  %0 = alloca i1, align 1
  store i1 true, ptr %0, align 1
  %1 = alloca i1, align 1
  store i1 false, ptr %1, align 1
  %2 = load i64, ptr %0, align 4
  call void @buchar_print_i64(i64 %2)
  %3 = load i64, ptr %1, align 4
  call void @buchar_print_i64(i64 %3)
  ret i64 0
}

define void @buchar_print_i64(i64 %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.buchar.i64, i64 %0)
  ret void
}

declare i32 @printf(ptr, ...)
