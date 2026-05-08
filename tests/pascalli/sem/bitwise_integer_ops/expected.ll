; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  call void @write_i64(i64 2)
  call void @write_newline()
  call void @write_i64(i64 7)
  call void @write_newline()
  call void @write_i64(i64 5)
  call void @write_newline()
  call void @write_i64(i64 4)
  call void @write_newline()
  call void @write_i64(i64 12)
  call void @write_newline()
  call void @write_i64(i64 3)
  call void @write_newline()
  call void @write_i64(i64 2)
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
