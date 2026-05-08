; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca i64, align 8
  store i64 3, ptr %0, align 4
  br label %for.header0

for.header0:                                      ; preds = %for.step2, %entry
  %1 = load i64, ptr %0, align 4
  %2 = icmp sge i64 %1, 1
  br i1 %2, label %for.body1, label %for.exit3

for.body1:                                        ; preds = %for.header0
  %3 = load i64, ptr %0, align 4
  call void @write_i64(i64 %3)
  call void @write_newline()
  br label %for.step2

for.step2:                                        ; preds = %for.body1
  %4 = load i64, ptr %0, align 4
  %5 = add i64 %4, -1
  store i64 %5, ptr %0, align 4
  br label %for.header0

for.exit3:                                        ; preds = %for.header0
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
