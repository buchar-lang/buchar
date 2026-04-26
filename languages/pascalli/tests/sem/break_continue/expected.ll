; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca i64, align 8
  store i64 0, ptr %0, align 4
  br label %while.header0

while.header0:                                    ; preds = %if.merge6, %if.then3, %entry
  %1 = load i64, ptr %0, align 4
  %2 = icmp slt i64 %1, 10
  br i1 %2, label %while.body1, label %while.exit2

while.body1:                                      ; preds = %while.header0
  %3 = load i64, ptr %0, align 4
  %4 = add i64 %3, 1
  store i64 %4, ptr %0, align 4
  %5 = load i64, ptr %0, align 4
  %6 = icmp eq i64 %5, 3
  br i1 %6, label %if.then3, label %if.merge4

while.exit2:                                      ; preds = %if.then5, %while.header0
  ret i32 0

if.then3:                                         ; preds = %while.body1
  br label %while.header0

if.merge4:                                        ; preds = %while.body1
  %7 = load i64, ptr %0, align 4
  %8 = icmp eq i64 %7, 6
  br i1 %8, label %if.then5, label %if.merge6

if.then5:                                         ; preds = %if.merge4
  br label %while.exit2

if.merge6:                                        ; preds = %if.merge4
  %9 = load i64, ptr %0, align 4
  call void @write_i64(i64 %9)
  call void @write_newline()
  br label %while.header0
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
