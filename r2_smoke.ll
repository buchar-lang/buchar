; ModuleID = 'bucle-module'
source_filename = "bucle-module"

define i32 @main() {
entry:
  %0 = alloca i64, align 8
  %1 = load i64, ptr %0, align 4
  ret i32 0
}
