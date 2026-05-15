; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca i64, align 8
  %1 = alloca i64, align 8
  store i64 10, ptr %0, align 4
  %2 = load i64, ptr %0, align 4
  call void @write_i64(i64 %2)
  call void @write_newline()
  %3 = load i64, ptr %0, align 4
  %4 = icmp slt i64 %3, 100
  br i1 %4, label %if.then0, label %if.else2

if.then0:                                         ; preds = %entry
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge1

if.merge1:                                        ; preds = %if.else2, %if.then0
  store i64 255, ptr %1, align 4
  %5 = load i64, ptr %1, align 4
  call void @write_i64(i64 %5)
  call void @write_newline()
  ret i32 0

if.else2:                                         ; preds = %entry
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge1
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
