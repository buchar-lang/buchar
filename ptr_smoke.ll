; ModuleID = 'bucle-module'
source_filename = "bucle-module"

define i32 @main() {
entry:
  %0 = alloca ptr, align 8
  %1 = alloca i64, align 8
  %2 = load ptr, ptr %0, align 8
  %3 = load ptr, ptr %0, align 8
  %4 = load i64, ptr %1, align 4
  ret i32 0
}
