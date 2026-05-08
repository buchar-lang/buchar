; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca i64, align 8
  store i64 3, ptr %0, align 4
  br label %while.header0

while.header0:                                    ; preds = %while.body1, %entry
  %1 = load i64, ptr %0, align 4
  %2 = icmp sgt i64 %1, 0
  br i1 %2, label %while.body1, label %while.exit2

while.body1:                                      ; preds = %while.header0
  %3 = load i64, ptr %0, align 4
  call void @write_i64(i64 %3)
  call void @write_newline()
  %4 = load i64, ptr %0, align 4
  %5 = sub i64 %4, 1
  store i64 %5, ptr %0, align 4
  br label %while.header0

while.exit2:                                      ; preds = %while.header0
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
