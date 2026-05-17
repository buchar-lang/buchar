; ModuleID = 'bucle-module'
source_filename = "bucle-module"

%PascalString = type { i64, i64, ptr }

@.str.lit.4 = private unnamed_addr constant [6 x i8] c"Hello\00", align 1
@.str.lit.12 = private unnamed_addr constant [6 x i8] c"Hello\00", align 1
@.str.lit.15 = private unnamed_addr constant [8 x i8] c", world\00", align 1
@.str.lit.22 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@.str.lit.31 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@.str.lit.40 = private unnamed_addr constant [6 x i8] c"world\00", align 1
@.str.lit.43 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@.str.lit.48 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1
@.str.lit.51 = private unnamed_addr constant [13 x i8] c"Hello, world\00", align 1
@.fmt.i64 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1
@.fmt.cstr = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.nl = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

define i32 @main() {
entry:
  %0 = alloca ptr, align 8
  store ptr null, ptr %0, align 8
  %1 = alloca i64, align 8
  %2 = call ptr @pascal_string_from_literal(ptr @.str.lit.4, i64 5)
  %3 = load ptr, ptr %0, align 8
  call void @pascal_string_free(ptr %3)
  %4 = call ptr @pascal_string_copy_heap(ptr %2)
  store ptr %4, ptr %0, align 8
  %5 = load ptr, ptr %0, align 8
  %6 = call i64 @pascal_string_length(ptr %5)
  store i64 %6, ptr %1, align 4
  %7 = load i64, ptr %1, align 4
  call void @write_i64(i64 %7)
  call void @write_newline()
  %8 = call ptr @pascal_string_from_literal(ptr @.str.lit.12, i64 5)
  %9 = call ptr @pascal_string_from_literal(ptr @.str.lit.15, i64 7)
  %10 = call ptr @pascal_string_concat(ptr %8, ptr %9)
  %11 = load ptr, ptr %0, align 8
  call void @pascal_string_free(ptr %11)
  %12 = call ptr @pascal_string_copy_heap(ptr %10)
  store ptr %12, ptr %0, align 8
  %13 = load ptr, ptr %0, align 8
  call void @write_cstr(ptr %13)
  call void @write_newline()
  %14 = call ptr @pascal_string_from_literal(ptr @.str.lit.22, i64 12)
  %15 = call ptr @pascal_string_copy(ptr %14, i64 1, i64 5)
  %16 = load ptr, ptr %0, align 8
  call void @pascal_string_free(ptr %16)
  %17 = call ptr @pascal_string_copy_heap(ptr %15)
  store ptr %17, ptr %0, align 8
  %18 = load ptr, ptr %0, align 8
  call void @write_cstr(ptr %18)
  call void @write_newline()
  %19 = call ptr @pascal_string_from_literal(ptr @.str.lit.31, i64 12)
  %20 = call ptr @pascal_string_copy(ptr %19, i64 8, i64 5)
  %21 = load ptr, ptr %0, align 8
  call void @pascal_string_free(ptr %21)
  %22 = call ptr @pascal_string_copy_heap(ptr %20)
  store ptr %22, ptr %0, align 8
  %23 = load ptr, ptr %0, align 8
  call void @write_cstr(ptr %23)
  call void @write_newline()
  %24 = call ptr @pascal_string_from_literal(ptr @.str.lit.40, i64 5)
  %25 = call ptr @pascal_string_from_literal(ptr @.str.lit.43, i64 12)
  %26 = call i64 @pascal_string_pos(ptr %24, ptr %25)
  store i64 %26, ptr %1, align 4
  %27 = load i64, ptr %1, align 4
  call void @write_i64(i64 %27)
  call void @write_newline()
  %28 = call ptr @pascal_string_from_literal(ptr @.str.lit.48, i64 3)
  %29 = call ptr @pascal_string_from_literal(ptr @.str.lit.51, i64 12)
  %30 = call i64 @pascal_string_pos(ptr %28, ptr %29)
  store i64 %30, ptr %1, align 4
  %31 = load i64, ptr %1, align 4
  call void @write_i64(i64 %31)
  call void @write_newline()
  ret i32 0
}

define ptr @pascal_string_from_literal(ptr %0, i64 %1) {
entry:
  %s = call ptr @pascal_string_alloc(i64 %1)
  %2 = getelementptr inbounds nuw %PascalString, ptr %s, i32 0, i32 2
  %data = load ptr, ptr %2, align 8
  %3 = call ptr @memcpy(ptr %data, ptr %0, i64 %1)
  %term = getelementptr i8, ptr %data, i64 %1
  store i8 0, ptr %term, align 1
  %4 = getelementptr inbounds nuw %PascalString, ptr %s, i32 0, i32 0
  store i64 %1, ptr %4, align 4
  ret ptr %s
}

define void @pascal_string_free(ptr %0) {
entry:
  %1 = icmp eq ptr %0, null
  br i1 %1, label %exit, label %do_free

do_free:                                          ; preds = %entry
  %2 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 2
  %data = load ptr, ptr %2, align 8
  call void @free(ptr %data)
  call void @free(ptr %0)
  br label %exit

exit:                                             ; preds = %do_free, %entry
  ret void
}

define ptr @pascal_string_copy_heap(ptr %0) {
entry:
  %1 = call ptr @pascal_string_copy(ptr %0, i64 1, i64 9223372036854775807)
  ret ptr %1
}

define i64 @pascal_string_length(ptr %0) {
entry:
  %1 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 0
  %2 = load i64, ptr %1, align 4
  ret i64 %2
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

define ptr @pascal_string_concat(ptr %0, ptr %1) {
entry:
  %2 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 0
  %alen = load i64, ptr %2, align 4
  %3 = getelementptr inbounds nuw %PascalString, ptr %1, i32 0, i32 0
  %blen = load i64, ptr %3, align 4
  %newlen = add i64 %alen, %blen
  %r = call ptr @pascal_string_alloc(i64 %newlen)
  %4 = getelementptr inbounds nuw %PascalString, ptr %r, i32 0, i32 2
  %rdata = load ptr, ptr %4, align 8
  %5 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 2
  %adata = load ptr, ptr %5, align 8
  %6 = call ptr @memcpy(ptr %rdata, ptr %adata, i64 %alen)
  %rdata2 = getelementptr i8, ptr %rdata, i64 %alen
  %7 = getelementptr inbounds nuw %PascalString, ptr %1, i32 0, i32 2
  %bdata = load ptr, ptr %7, align 8
  %8 = call ptr @memcpy(ptr %rdata2, ptr %bdata, i64 %blen)
  %term = getelementptr i8, ptr %rdata, i64 %newlen
  store i8 0, ptr %term, align 1
  %9 = getelementptr inbounds nuw %PascalString, ptr %r, i32 0, i32 0
  store i64 %newlen, ptr %9, align 4
  ret ptr %r
}

define void @write_cstr(ptr %0) {
entry:
  %1 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 2
  %data = load ptr, ptr %1, align 8
  %2 = call i32 (ptr, ...) @printf(ptr @.fmt.cstr, ptr %data)
  ret void
}

define internal ptr @pascal_string_copy(ptr %0, i64 %1, i64 %2) {
entry:
  %3 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 0
  %srclen = load i64, ptr %3, align 4
  %start = sub i64 %1, 1
  %avail = sub i64 %srclen, %start
  %usecount = icmp sle i64 %2, %avail
  %actual = select i1 %usecount, i64 %2, i64 %avail
  %neg = icmp slt i64 %actual, 0
  %safe = select i1 %neg, i64 0, i64 %actual
  %r = call ptr @pascal_string_alloc(i64 %safe)
  %4 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 2
  %sdata = load ptr, ptr %4, align 8
  %src = getelementptr i8, ptr %sdata, i64 %start
  %5 = getelementptr inbounds nuw %PascalString, ptr %r, i32 0, i32 2
  %rdata = load ptr, ptr %5, align 8
  %6 = call ptr @memcpy(ptr %rdata, ptr %src, i64 %safe)
  %term = getelementptr i8, ptr %rdata, i64 %safe
  store i8 0, ptr %term, align 1
  %7 = getelementptr inbounds nuw %PascalString, ptr %r, i32 0, i32 0
  store i64 %safe, ptr %7, align 4
  ret ptr %r
}

define i64 @pascal_string_pos(ptr %0, ptr %1) {
entry:
  %2 = getelementptr inbounds nuw %PascalString, ptr %0, i32 0, i32 2
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %PascalString, ptr %1, i32 0, i32 2
  %5 = load ptr, ptr %4, align 8
  %hit = call ptr @strstr(ptr %5, ptr %3)
  %6 = icmp eq ptr %hit, null
  br i1 %6, label %miss, label %found

found:                                            ; preds = %entry
  %7 = ptrtoint ptr %hit to i64
  %8 = ptrtoint ptr %5 to i64
  %9 = sub i64 %7, %8
  %10 = add i64 %9, 1
  ret i64 %10

miss:                                             ; preds = %entry
  ret i64 0
}

declare i32 @printf(ptr, ...)

declare void @free(ptr)

define internal ptr @pascal_string_alloc(i64 %0) {
entry:
  %s = call ptr @malloc(i64 24)
  %1 = getelementptr inbounds nuw %PascalString, ptr %s, i32 0, i32 0
  store i64 0, ptr %1, align 4
  %2 = getelementptr inbounds nuw %PascalString, ptr %s, i32 0, i32 1
  store i64 %0, ptr %2, align 4
  %dsz = add i64 %0, 1
  %data = call ptr @malloc(i64 %dsz)
  store i8 0, ptr %data, align 1
  %3 = getelementptr inbounds nuw %PascalString, ptr %s, i32 0, i32 2
  store ptr %data, ptr %3, align 8
  ret ptr %s
}

declare ptr @memcpy(ptr, ptr, i64)

declare ptr @malloc(i64)

declare ptr @strstr(ptr, ptr)
