; ModuleID = 'bucle-module'
source_filename = "bucle-module"

@.str.lit.3 = private unnamed_addr constant [6 x i8] c"Hello\00", align 1
@.str.lit.7 = private unnamed_addr constant [6 x i8] c"Hello\00", align 1
@.str.lit.8 = private unnamed_addr constant [8 x i8] c", world\00", align 1
@.str.lit.11 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@.str.lit.16 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@.str.lit.21 = private unnamed_addr constant [6 x i8] c"world\00", align 1
@.str.lit.22 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@.str.lit.25 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1
@.str.lit.26 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.cstr = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@_concat_buf = private global [2048 x i8] zeroinitializer, align 1
@_copy_buf = private global [2048 x i8] zeroinitializer, align 1

define i32 @main() {
entry:
  %0 = alloca ptr, align 8
  %1 = alloca i64, align 8
  store ptr @.str.lit.3, ptr %0, align 8
  %2 = load ptr, ptr %0, align 8
  %3 = call i64 @pascal_strlen(ptr %2)
  store i64 %3, ptr %1, align 4
  %4 = load i64, ptr %1, align 4
  call void @write_i64(i64 %4)
  call void @write_newline()
  %5 = call ptr @pascal_concat(ptr @.str.lit.7, ptr @.str.lit.8)
  store ptr %5, ptr %0, align 8
  %6 = load ptr, ptr %0, align 8
  call void @write_cstr(ptr %6)
  call void @write_newline()
  %7 = call ptr @pascal_copy(ptr @.str.lit.11, i64 1, i64 5)
  store ptr %7, ptr %0, align 8
  %8 = load ptr, ptr %0, align 8
  call void @write_cstr(ptr %8)
  call void @write_newline()
  %9 = call ptr @pascal_copy(ptr @.str.lit.16, i64 8, i64 5)
  store ptr %9, ptr %0, align 8
  %10 = load ptr, ptr %0, align 8
  call void @write_cstr(ptr %10)
  call void @write_newline()
  %11 = call i64 @pascal_pos(ptr @.str.lit.21, ptr @.str.lit.22)
  store i64 %11, ptr %1, align 4
  %12 = load i64, ptr %1, align 4
  call void @write_i64(i64 %12)
  call void @write_newline()
  %13 = call i64 @pascal_pos(ptr @.str.lit.25, ptr @.str.lit.26)
  store i64 %13, ptr %1, align 4
  %14 = load i64, ptr %1, align 4
  call void @write_i64(i64 %14)
  call void @write_newline()
  ret i32 0
}

define i64 @pascal_strlen(ptr %0) {
entry:
  %1 = call i64 @strlen(ptr %0)
  ret i64 %1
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

define ptr @pascal_concat(ptr %0, ptr %1) {
entry:
  %2 = call ptr @strcpy(ptr @_concat_buf, ptr %0)
  %3 = call ptr @strcat(ptr @_concat_buf, ptr %1)
  ret ptr @_concat_buf
}

define void @write_cstr(ptr %0) {
entry:
  %1 = call i32 (ptr, ...) @printf(ptr @.fmt.cstr, ptr %0)
  ret void
}

define ptr @pascal_copy(ptr %0, i64 %1, i64 %2) {
entry:
  %3 = sub i64 %1, 1
  %4 = getelementptr i8, ptr %0, i64 %3
  %5 = call ptr @strncpy(ptr @_copy_buf, ptr %4, i64 %2)
  %6 = getelementptr i8, ptr @_copy_buf, i64 %2
  store i8 0, ptr %6, align 1
  ret ptr @_copy_buf
}

define i64 @pascal_pos(ptr %0, ptr %1) {
entry:
  %2 = call ptr @strstr(ptr %1, ptr %0)
  %3 = icmp eq ptr %2, null
  br i1 %3, label %notfound, label %found

found:                                            ; preds = %entry
  %4 = ptrtoint ptr %2 to i64
  %5 = ptrtoint ptr %1 to i64
  %6 = sub i64 %4, %5
  %7 = add i64 %6, 1
  ret i64 %7

notfound:                                         ; preds = %entry
  ret i64 0
}

declare i32 @printf(ptr, ...)

declare i64 @strlen(ptr)

declare ptr @strcpy(ptr, ptr)

declare ptr @strcat(ptr, ptr)

declare ptr @strncpy(ptr, ptr, i64)

declare ptr @strstr(ptr, ptr)
