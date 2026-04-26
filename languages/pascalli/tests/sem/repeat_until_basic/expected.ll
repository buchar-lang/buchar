; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca i64, align 8
  store i64 1, ptr %0, align 4
  br label %repeat.body0

repeat.body0:                                     ; preds = %repeat.cond1, %entry
  %1 = load i64, ptr %0, align 4
  call void @write_i64(i64 %1)
  call void @write_newline()
  %2 = load i64, ptr %0, align 4
  %3 = add i64 %2, 1
  store i64 %3, ptr %0, align 4
  br label %repeat.cond1

repeat.cond1:                                     ; preds = %repeat.body0
  %4 = load i64, ptr %0, align 4
  %5 = icmp sgt i64 %4, 3
  br i1 %5, label %repeat.exit2, label %repeat.body0

repeat.exit2:                                     ; preds = %repeat.cond1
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
