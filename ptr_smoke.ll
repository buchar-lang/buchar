; ModuleID = 'bucle-module'
source_filename = "bucle-module"

define i32 @main() {
entry:
  %0 = alloca ptr, align 8
  %1 = alloca i64, align 8
  %2 = call ptr @malloc(i64 8)
  store ptr %2, ptr %0, align 8
  %3 = load ptr, ptr %0, align 8
  store i64 42, ptr %3, align 4
  %4 = load ptr, ptr %0, align 8
  %5 = load i64, ptr %4, align 4
  store i64 %5, ptr %1, align 4
  %6 = load ptr, ptr %0, align 8
  call void @free(ptr %6)
  %7 = load i64, ptr %1, align 4
  store ptr %1, ptr %1, align 8
  ret i32 0
}

declare ptr @malloc(i64)

declare void @free(ptr)
