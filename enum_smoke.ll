; ModuleID = 'bucle-module'
source_filename = "bucle-module"

define i32 @main() {
entry:
  %0 = alloca i64, align 8
  %1 = alloca i64, align 8
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  store i64 255, ptr %1, align 4
  store i64 1000, ptr %2, align 4
  store i64 -10, ptr %3, align 4
  store i64 99999, ptr %4, align 4
  store i64 42, ptr %5, align 4
  ret i32 0
}
