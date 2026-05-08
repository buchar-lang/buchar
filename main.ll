; ModuleID = 'bucle-module'
source_filename = "bucle-module"

define i32 @main() {
entry:
  %0 = alloca i64, i64 5, align 8
  %1 = getelementptr inbounds i64, ptr %0, i64 1
  store i64 42, ptr %1, align 4
  ret i32 0
}
