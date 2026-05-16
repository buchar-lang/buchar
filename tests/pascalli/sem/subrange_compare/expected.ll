; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca i64, align 8
  store i64 5, ptr %0, align 4
  %1 = load i64, ptr %0, align 4
  %2 = icmp slt i64 %1, 8
  br i1 %2, label %if.then0, label %if.else2

if.then0:                                         ; preds = %entry
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge1

if.merge1:                                        ; preds = %if.else2, %if.then0
  %3 = load i64, ptr %0, align 4
  %4 = icmp eq i64 %3, 5
  br i1 %4, label %if.then3, label %if.else5

if.else2:                                         ; preds = %entry
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge1

if.then3:                                         ; preds = %if.merge1
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge4

if.merge4:                                        ; preds = %if.else5, %if.then3
  %5 = load i64, ptr %0, align 4
  %6 = icmp sgt i64 %5, 6
  br i1 %6, label %if.then6, label %if.else8

if.else5:                                         ; preds = %if.merge1
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge4

if.then6:                                         ; preds = %if.merge4
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge7

if.merge7:                                        ; preds = %if.else8, %if.then6
  ret i32 0

if.else8:                                         ; preds = %if.merge4
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge7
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
