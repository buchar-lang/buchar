; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca ptr, align 8
  store ptr null, ptr %0, align 8
  %1 = load ptr, ptr %0, align 8
  %2 = icmp eq ptr %1, null
  br i1 %2, label %if.then0, label %if.else2

if.then0:                                         ; preds = %entry
  call void @write_i64(i64 1)
  call void @write_newline()
  br label %if.merge1

if.merge1:                                        ; preds = %if.else2, %if.then0
  %3 = call ptr @malloc(i64 8)
  store ptr %3, ptr %0, align 8
  %4 = load ptr, ptr %0, align 8
  store i64 99, ptr %4, align 4
  %5 = load ptr, ptr %0, align 8
  %6 = icmp ne ptr %5, null
  br i1 %6, label %if.then3, label %if.else5

if.else2:                                         ; preds = %entry
  call void @write_i64(i64 0)
  call void @write_newline()
  br label %if.merge1

if.then3:                                         ; preds = %if.merge1
  %7 = load ptr, ptr %0, align 8
  %8 = load i64, ptr %7, align 4
  call void @write_i64(i64 %8)
  call void @write_newline()
  br label %if.merge4

if.merge4:                                        ; preds = %if.else5, %if.then3
  %9 = load ptr, ptr %0, align 8
  call void @free(ptr %9)
  store ptr null, ptr %0, align 8
  %10 = load ptr, ptr %0, align 8
  %11 = icmp eq ptr %10, null
  br i1 %11, label %if.then6, label %if.else8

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

declare ptr @malloc(i64)

declare void @free(ptr)

declare i32 @printf(ptr, ...)
