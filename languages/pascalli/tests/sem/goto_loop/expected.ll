; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca i64, align 8
  store i64 3, ptr %0, align 4
  br label %label.again

label.again:                                      ; preds = %if.then0, %entry
  %1 = load i64, ptr %0, align 4
  %2 = icmp sgt i64 %1, 0
  br i1 %2, label %if.then0, label %if.merge1

if.then0:                                         ; preds = %label.again
  %3 = load i64, ptr %0, align 4
  call void @write_i64(i64 %3)
  call void @write_newline()
  %4 = load i64, ptr %0, align 4
  %5 = sub i64 %4, 1
  store i64 %5, ptr %0, align 4
  br label %label.again

if.merge1:                                        ; preds = %label.again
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
